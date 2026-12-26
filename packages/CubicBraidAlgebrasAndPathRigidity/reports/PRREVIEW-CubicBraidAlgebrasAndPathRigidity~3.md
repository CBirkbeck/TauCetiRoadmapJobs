# Review of CubicBraidAlgebrasAndPathRigidity (pull request #6759 at 72d815f)
**Verdict:** accepted

**Summary.** Accepted: the three findings of the previous review are repaired and the repairs introduce no new problem. Freeness now has a route that closes inside the roadmap (spanning in §1.1, generic modules in §§2.1–2.2, independence in the new §2.3), the full twist's centrality is cited from GeometricTopology §4.12, and the G₂ comparison of §5.2 cites the Kac–Walton section with its hypotheses. There are no small corrections and two format notes, none blocking; the text of [W] is still unread, and one point is left for the human reviewers.

## N01 — Two sentences describe the state of the work, not the mathematics.

In §2.3, "they remain admitted interface targets" (line 210), and in the References, "the article text remains to be independently read" (line 515). A reader a year from now cannot tell what either refers to. The first can go (the Lean file's docstring already says the proofs are admitted); the second would read "locators as cited by [B4], proof of Theorem 3.4".

## N02 — §5.2 does not say which fundamental weight of G₂ is Λ₁, and calls the supplier's hypothesis "alcove bound".

The list "0, Λ₁, 2Λ₁, Λ₂" and "send V to [Λ₁]" (lines 422–423) are right only when Λ₁ is the short fundamental weight (the 7-dimensional module): the alcove at ℓ=10 is then `2a+3b<5` for `aΛ₁+bΛ₂`. A clause saying so would spare the reader the computation. QuantumGroupsAtRootsOfUnity calls the hypothesis of its §9.5 Sawin's bound (`0 ∈ C_ℓ`); for G₂ with 3∤ℓ it reads ℓ ≥ 6, which ℓ=10 meets, and naming it so lets a reader find it.

## Previous findings

- R01 — repaired: §1.1 keeps "Prove spanning by the published bimodule decompositions" (Needs §0.1); new §2.3 (Needs §§1.1, 2.1–2.2) derives independence, `Basis` values, tower injectivity and base change; §§2.1–2.2 "must not assume the freeness conclusion of §2.3".
- R02 — repaired: "Reuse the Garside element Δₙ and centrality of Δₙ² from GeometricTopology §4.12, and prove the comparison Δₙ²=(σ₁⋯σₙ₋₁)ⁿ"; Needs "§0.1; GeometricTopology §4.12"; a supplier contract "From GeometricTopology" is added.
- R03 — repaired: Needs of §5.2 now lists QuantumGroupsAtRootsOfUnity §9.5; the text states characteristic zero, algebraically closed, the bound, ℓ=ord(q²)=10, labels 0, Λ₁, 2Λ₁, Λ₂ and the explicit map; the contract names §9.5.
- C01 — repaired: [W] is cited as Adv. Math. 177 (2003), 66–104, Lemmas 5.5–5.6 and Proposition 5.7; the preprint address and its page numbers are gone. The text itself is still unread (below).
- C02 — repaired: "[G2] §5.3, Theorem 5.3" in the text and the References line of §3.2.
- C03 — repaired: "`hd : 2 ≤ d` … is retained only to match [B4] Lemma 3.3; it is not asserted to be necessary", in §3.2 and in the Lean docstring.
- C04 — repaired: "eigenvalue-parameter permutations with their coefficient maps".
- C05 — repaired: the Summary's first sentence names "the classification of ribbon categories with G₂ fusion rules stated in `G2TensorCategoryReconstruction`".
- C06 — repaired: `metadata.toml` has `core = true` after the topic.
- N01 — repaired: §2.3 names `CubicQuot` and the two rank theorems; §3.2 names `AB2Data.adjoin_eq_top`, `projectorZero`, `projectorZero_idempotent` with "`l0` denotes the README's λ₃". The gauge-uniqueness companion was an offer and is not added.
- N02 — repaired: "do not copy the different cross-term printed in [G2] v1, Theorem 2.2".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.2 full twist (changed) | supplier text; n = 2 | GeometricTopology §4.12: defines Δ_n, proves Δ_n² central, centre for n ≥ 3; Δ₂ = σ₁, Δ₂² = σ₁² = (σ₁)² | cited, comparison kept here | none |
| 0.2 parameter permutations (changed) | B4 Lemma 1.15 | permutations of the three eigenvalues act on the coefficient ring; text now says so | agrees | none |
| 1.1 spanning families (changed) | counts | 3; 3+18+3 = 24; 27·24 = 648 = 72·9; only spanning claimed | no independence claimed before §2.3 | none |
| 1.1 Check (new) | R = k[q], M = R/(q) | fibre at (q): k, dimension 1; M⊗k(q) = 0, so M not free of rank 1 | true, and separates fibre from generic rank | none |
| 2.1, 2.2 Needs (changed) | cycle test | 2.1: 0.1, 1.1–1.2; 2.2: 0.1, 1.1–1.2, 2.1; 2.3: 1.1, 2.1–2.2; 1.1: 0.1 | acyclic; upper bound for "exhaustion" from 1.1 | none |
| 2.3 freeness route (new) | sums; the domain step; A₃-family | 3+12+9 = 24; 3+12+63+216+192+162 = 648; N spanning elements with generic dimension ≥ N are K-independent, hence R-independent; 648 products gᵢbⱼ give A₄ ≅ A₃²⁷ and injectivity | sound | none |
| 2.3 base change | R → R′ | free of rank N over ℤ[a,b,c^±1] gives free of rank N over every R; finrank needs R nontrivial (Lean has it) | agrees with Lean | none |
| 3.2 locators (changed) | G2 v1, W | G2: Theorem 5.3 in §5.3 (previous review); W: published numbers as B4 cites them | G2 agrees; W unread | none |
| 5.2 comparison (changed) | G₂ alcove at ℓ=10; convention; bound | θ_s^∨ = 2α₁^∨+3α₂^∨: 2(a+1)+3(b+1) < 10 gives (0,0),(1,0),(2,0),(0,1); G2 §1.5: q² primitive (k+12)th root, k=−2 gives 10; h = 6 ≤ 10 | four labels 0, Λ₁, 2Λ₁, Λ₂ with Λ₁ short | N02 |
| 5.2 V ↦ [Λ₁] | classical product; dimension | 7⊗7 = 1+7+14+27, all four in the alcove: V² = 1+V+A+B; d(Λ₁) = 1+φ−φ−2 = −1 = φ·(−1/φ) | fusion rules only, as the text says | none |
| Lean rank theorems (docstring changed) | section reference | docstring: §2.3; README §2.3 names both | agree | none |
| Lean `AB2Data.adjoin_eq_top` (docstring changed) | d = 1 | conclusion automatic for d = 1; docstring and §3.2 now say hd is kept to match the source | agree | none |

The rows for the untouched statements stand as in the previous review, of `fe5cf37`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | GeometricTopology §4.12 | yes (main) | yes: Garside element Δ_n, Δ_n² central | on `TauCeti.BraidGroup`, the same carrier |
| 5.2 | QuantumGroupsAtRootsOfUnity §2.2 | yes (main) | yes: the braiding | none |
| 5.2 | QuantumGroupsAtRootsOfUnity §2.3 | yes (main) | yes: ribbon structure and twist | none |
| 5.2 | QuantumGroupsAtRootsOfUnity §9.2 | yes (main) | yes: the semisimplified category | none |
| 5.2 | QuantumGroupsAtRootsOfUnity §9.5 | yes (main) | yes: Kac–Walton formula, characteristic 0, algebraically closed, Sawin's bound | ℓ = ord(q²) by its Conventions; alcove by its §0.3 |
| 5.2 | QuantumGroupsAtRootsOfUnity §10.1 | yes (main) | yes: even-label simples of `PGL₂` | none |
| 5.2 | QuantumGroupsAtRootsOfUnity §10.2 | yes (main) | yes: Temperley–Lieb comparison | none |
| 5.2 | PivotalSpherical §6.1 | yes (main and head) | yes: squared norms | none |
| 5.2 | PivotalSpherical §6.2 | yes (main and head) | yes: global dimension | none |
| 5.2 | PivotalSpherical §6.4 | yes (at this head) | yes: Deligne product with componentwise structures | text of this pull request |

- Source locators checked against the text in this round: 2 (G2 v1 §1.5 and Definition 1.4 for ord(q²) = k+12 and Lemma 1.5(c)); the others of the changed passages (M, paragraph before Theorem 1.2; B4 Lemma 1.15; G2 v1 Theorem 2.2 and Theorem 5.3) were read in the previous round and are cited as it found them.
- Supplier sections opened: GeometricTopology §4.12; QuantumGroupsAtRootsOfUnity Conventions (parameter), §0.3, §9.5; headings of §§2.2, 2.3, 9.2, 10.1, 10.2; PivotalSpherical §§6.1, 6.2, 6.4 at this head.
- Cross-roadmap citations resolved: 10 of 10. The consumer G2TensorCategoryReconstruction, at its open head, cites §§0.1, 0.2, 2.1, 2.2, 3.1, 3.2, 4.1–4.3, 5.1, 5.2 of this roadmap and not §1.1 for bases, so the move of freeness to §2.3 breaks none of its citations.
- Elaboration of `Suggested.lean`: four `sorry` warnings, nothing else. The diff changes two docstrings and no statement; pins Mathlib `9a422c5`, Tau Ceti `f98bd9c`, as the description says.
- Dependency check: `depcheck: 148 roadmaps, 757 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. No supplier gap. Nothing changes outside the pull request's own folders and its fingerprint record.
- Pull request text: title and description read against this head; no sentence contradicted (spanning §1.1, modules §§2.1–2.2, freeness §2.3; GeometricTopology §4.12; §9.5 with ℓ = k+12 = 10; d ≥ 2 kept to match Lemma 3.3; [W] unread).
- Filed text: none found.

Overlap check: read G2TensorCategoryReconstruction (#6762), G2PolynomialRecognitionAndDeformations (#6755), TypeAFusionReconstruction (#6695), QuantumGroupModularData, TemperleyLieb and GeometricTopology §4.12 (main); the full twist and its centrality are owned by GeometricTopology §4.12 and now cited; the categorical braid action, path spaces and four-object product are owned here and cited by #6762; nothing else shared.

Source independence: changed passages only: 5 passages (§1.1 closing paragraphs, §2.3, §0.2, the comparison paragraph of §5.2, the QuantumGroupsAtRootsOfUnity contract) compared with 3 sources (M, B4, G2), none shared; the route of §2.3 is the roadmap's own and differs from M's; largest share B4, as before; no layer added, removed or reordered, so the contents were not compared again. [W] could not be read.

Research link: Layers 1–4 state Marin's freeness theorem for the cubic Hecke algebras of G₄ and G₂₅ (2012) and the Martirosyan–Wenzl classification of diagonalizable simple modules of the four-strand algebra (2025 preprint), used in their reconstruction of tensor categories of type G₂ (2025 preprint); rests on B4 (introduction) and the README's opening.

Scope: mainstream mathematics — ranks 24 and 648: Marin, J. Pure Appl. Algebra 216 (2012), 2754–2782; Cauchy system: Wenzl, Adv. Math. 177 (2003), 66–104 (both venues from Crossref). The rigidity and classification statements are in two unpublished 2025 arXiv preprints of Martirosyan–Wenzl, counted with these; no author matches the pull request's.

## Filed text

Filed text: none found.

## Not verifiable

- [W], Lemmas 5.5–5.6 and Proposition 5.7 (Adv. Math. 177): the published text is behind the publisher's paywall and was not read; the closed forms for b(r,3) and dᵣ(λ₃) stand as checked for n = 1 and against [B4] and [G2] in the previous round. The README says the same of itself.
- The entries of the matrices in [MW] Table 4 were not checked against the braid and cubic relations; §2.2 makes that a target.

Automatic checks set aside as false positives: the scan for process words flagged "stand-in" in the supplier contracts, where the sentence says that no substitute for the library's ribbon category is built; it describes the design and marks no placeholder.

## Source issues

- none

## For the human reviewers

- Licence: the last line of the README and the module docstring of `Suggested.lean` carry an author credit with a personal e-mail address and the names of two AI tools; whether such a line belongs in a roadmap is a project decision.
