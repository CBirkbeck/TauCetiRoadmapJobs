# Review of SchurWeyl (pull request #3027 at 61d121e)
Folder: `TauCetiRoadmap/RepresentationTheory/SchurWeyl/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 51 changed lines since `8703658`. What was checked: the new §8.4 (the `(GL_n, GL_m)`-duality on polynomial functions on `n × m` matrices, with its joint highest weight lines), recomputed under both actions it states and, this round, read against Howe–Umeda at every locator it gives; its three Checks; its inputs from §8.1, Layer 6 and ClassicalGroups §§2.2, 3.1 and 3.3; the roadmaps that cite it; and the edited guide, consumer, scope, contract and reference lines. Accepted: no finding and no small correction; two format notes, neither blocking. Nothing new is left for a human to decide; one standing note on testing is recorded below.

## N01 — The Checks of §8.4 count dimensions, which are the same under both actions it states

A Check that pins the convention would catch a swapped transpose or inverse. For example: for `g = diag(2, 3)` in the first factor, `x₁₁ ↦ 2·x₁₁` under `P(ᵗg X)` and `x₁₁ ↦ ½·x₁₁` under `P(g⁻¹ X)`; for the upper unipotent `u` with entry `1`, `P(ᵗu X)` fixes `x₁₁`, while `P(u⁻¹ X)` sends it to `x₁₁ − x₂₁`. So `det_1 = x₁₁` is a highest weight vector for the upper triangular Borel subgroup under the first action only.

## N02 — The consumer list names one of the three roadmaps that cite §8.4

The sentence added to the downstream consumers (line 2143) names MetaplecticAutomorphicForms §3.7a. In this pull request TensorInductionAndFiniteGroupInputs 7.1 and ThetaChainsOnDefiniteUnitaryGroups 3.4 also state corollaries of §8.4; the sentence would be complete with them.

## Previous findings

- none: the previous review of this folder raised no finding. Of its remarks: C01 is repaired (the *Needs:* line of §8.4 now reads "ClassicalGroups §§2.2, 3.1 and 3.3"); C02 is deferred (D01, below); C03 is repaired (the Layer 0 contract names "Mathlib's `YoungDiagram.equivPartition`"); N01 is not taken up and is restated above; N02 is repaired (the four theorems are named `nonempty_…`).

## Deferred findings

- D01 — stands

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §8.4 decomposition | `(n,m,k) = (1,2,2), (2,2,2), (2,3,2), (2,2,3), (1,1,k)`; `k = 0` | `3 = 1·3`; `10 = 9 + 1`; `21 = 18 + 3`; `20 = 4·4 + 2·2 + 0`; `1 = 1·1`; `1 = 𝕊^∅ ⊗ 𝕊^∅` | holds |
| §8.4 action `P(ᵗg X h)` is a left action | `(g₁,h₁)` after `(g₂,h₂)` | `P(ᵗg₂ ᵗg₁ X h₁h₂) = P(ᵗ(g₁g₂) X h₁h₂)` | holds |
| §8.4 coordinates as `e_i ⊗ f_j` | `(g,h)·x_ij` | `Σ_(a,b) g_ai h_bj x_ab`, the coordinates of `g e_i ⊗ h f_j` | holds |
| §8.4 highest weight lines `det_λ` | upper triangular `b, c`; `λ = (2,1)`, `n = m = 2` | `det_i(ᵗb X c) = ∏_(a≤i) b_aa c_aa · det_i(X)`; `x₁₁(x₁₁x₂₂ − x₁₂x₂₁)`: degree `3 = Σ i(λ_i − λ_(i+1))`, weight `(2,1)` on each side | holds |
| §8.4 variant `P(g⁻¹ X h)` | `g = diag(2,3)`; unipotents with entry `1` | `x₁₁ ↦ ½x₁₁` (weight `−e₁`); lower unipotent fixes `x₁₁`, upper gives `x₁₁ − x₂₁` | holds: contragredient, lower Borel |
| §8.4 route (invariants of `S^λ ⊗ S^μ`) | `k = 2` | `(S^(2) ⊗ S^(1,1))^(S₂) = sgn^(S₂) = 0`; `(S^(1,1) ⊗ S^(1,1))^(S₂)` of dimension `1` | holds |
| §8.4 boundary (`n, m ≥ 1`; `ℓ(λ) > n`) | `n = 1`, `λ = (1,1)` | `𝕊^((1,1))(ℂ) = ⋀²ℂ = 0`, so the bound `ℓ(λ) ≤ min(n,m)` loses nothing | holds |
| §8.4 Checks | as written | `3 = 1·3`; `10 = 3·3 + 1·1`; `21 = 3·6 + 1·3` | all true |
| §8.4 against Howe–Umeda §1 | (1.3′), (1.13)–(1.16), printed pp. 568–569 | source: action through `P(ᵗg T)` and `P(Tg)`, multiplicity-free sum over decreasing `D`, leading minors `γ_k`, vector `∏ γ_k^(a_k − a_(k+1))`; README: the same for `n = m` | supported |
| §8.4 against Howe–Umeda §11.1 | (11.1.1)–(11.1.3), printed p. 584 | source: `n × m` sum over diagrams of depth `≤ min(n, m)`, generators `⋀ᵏℂⁿ ⊗ ⋀ᵏℂᵐ`, upper triangular Borel pair; README: the same | supported |
| Layer 6 input of §8.4 (row orthogonality) | `n = 3`, class sizes `1, 3, 2` | rows `(1,1,1)`, `(2,0,−1)`: `2 + 0 − 2 = 0`; `(2,0,−1)` with itself: `4 + 0 + 2 = 6 = 3!` | true |
| Headline: Schur–Weyl (§8.1), consumed by §8.4 | `d = n = 2`; `d = 1, n = 2` | `4 = 1·3 + 1·1`; `1 = 1·1 + 1·0` | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.4 | ClassicalGroups §2.2 | yes, at this head: "2.2 Young symmetrizers and the Schur functor" | yes: the Schur functor as a `GLₙ`-subrepresentation, with its vanishing above `n` rows | unchanged by this pull request |
| §8.4 | ClassicalGroups §3.1 | yes: "3.1 The maximal torus and weight spaces" | yes: the diagonal torus and its weight spaces, on which the weights of the minors are read | — |
| §8.4 | ClassicalGroups §3.3 | yes: "3.3 Highest weight and the classification" | yes: the classification and the Schur functor of shape `λ` (at most `n` rows) as the irreducible of highest weight `λ` | gives irreducibility and non-isomorphism |
| §8.4 (comparison sentence, not a need) | AutomorphicLFunctionsAndLocalFactorsPartII §4.4 | yes, on `main`: "4.4 Cauchy decomposition and highest minor vectors" | yes: the `P(g⁻¹ X h)` form for `n = m`, lower/upper Borel pair | D01 |
| Downstream consumers | MetaplecticAutomorphicForms §3.7a | yes, at this head: "3.7a Compact dual pairs `(U(n), U(p, q))`" | yes: its *Needs:* cites SchurWeyl §8.4 | — |

- Source locators checked against the text: 2 groups, 9 numbered formulas (Howe–Umeda (1.3′), (1.13)–(1.16), (11.1.1)–(11.1.3)), with their printed pages 568, 569 and 584, read in the GDZ copy of the article. Of the seeded sample only 8.4 lies in the change; the other fourteen targets lie in text the change neither touches nor affects.
- Library declarations opened at the pin: `TauCeti.symmetricCharacterTable_row_orthogonality` (`RepresentationTheory/Symmetric/Specht/Orthogonality.lean`), `TauCeti.simple_schurFunctor_iff` (`RepresentationTheory/ClassicalGroups/WeylModule/Irreducible.lean`). Neither pin states the `(GL_n, GL_m)` decomposition of representations.
- Cross-roadmap citations resolved: the five of the table; the consumers TensorInductionAndFiniteGroupInputs 7.1 and ThetaChainsOnDefiniteUnitaryGroups 3.4 cite §8.4 for what it states; `Determinant.exists_vaccarino` and `Determinant.isPseudocharacter_trace` are declared in IntegralHeckeAndGaloisDeterminants' `Suggested.lean` on `main`, as the README says.
- Record against the merge base: 0 layers removed or retitled, 0 headings removed, 1 section added (§8.4); `Suggested.lean` unchanged, so no signature was re-compared and no headline added or removed. §8.4 states representations of `GL_n(ℂ) × GL_m(ℂ)` on a graded piece of a polynomial ring; it is a README target and adds no declaration.
- Elaboration of `Suggested.lean`: 51 `declaration uses sorry` warnings, no error, no other message.
- Dependency check: `depcheck: 37 roadmaps, 166 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: every check passed. The pull request's other folders are its own; nothing else changes outside this folder.
- Pull request text against the head: the description says that MetaplecticAutomorphicForms gains §3.7a "with RepresentationTheory/SchurWeyl §8.4 (… added here) as a new supplier" and that ThetaChainsOnDefiniteUnitaryGroups gains §8.4 as a supplier; both as the head has them. It removes or renumbers nothing in this folder and says nothing to the contrary.

Overlap check: read SymmetricFunctions, ClassicalGroups, ModularSchurWeyl (on `main`; ClassicalGroups also at this head); none owns the `(GL_n, GL_m)`-duality. The one shared object is the complex `n = m` case with AutomorphicLFunctionsAndLocalFactorsPartII §4.4: SchurWeyl §8.4 owns the rectangular complex statement, that roadmap its rational characteristic-zero form (D01). The open pull requests listed as closest were not given as checkouts, so ownership against them was not checked. #5317 also changes this README and the two heads conflict; both descriptions say that no order is fixed and that whichever merges second is rebased onto the first.

Source independence: changed passages only; 5 passages compared (the statement of §8.4, its route, its Checks, the consumer sentence, the reference entry) with 1 source, Howe–Umeda (1991), none shared: the README's statement is in its own words and its route (Schur–Weyl duality for each factor plus character orthogonality) is not the source's. Howe–Umeda has 2 of the 2 locators of the changed text. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: §8.4 is the `(GL_n, GL_m)`-duality of Howe–Umeda (1991, §§1 and 11.1), the type-A case of Howe duality, which MetaplecticAutomorphicForms §3.7a uses for compact dual pairs; Layer 10 states the Procesi–Razmyslov, Donkin and Zubkov matrix-invariant theorems. Rests on Howe–Umeda as read and on the README's references and consumer list.

## Not verifiable

- In the scan of Howe–Umeda the exponents of formula (1.16) are not legible in the recognised text; the shape of the vector (a product of powers of the minors `γ_k`, indexed by the components of `D`) is, and the exponents `λ_i − λ_(i+1)` were confirmed by the weight computation in the table.
- Procesi 1976, Procesi 1984 and Domokos–Kuzmin–Zubkov 2002 are behind a paywall and were not read; the change cites none of them.

Automatic checks set aside as false positives: the supplier gap reported as inherited from `main`. The `gap:` token in §10.10 and in the consumer list names a gap that NonabelianLevelStructures declares against LanglandsParameterStacks and that §10.10 meets; this roadmap declares no gap.

## Source issues

- none

## For the human reviewers

- Not tested: Procesi (1976, 1984) has the largest share of the README's locators but is behind a paywall and was not read. The changed passages cite only Howe–Umeda (1991), which was read.
