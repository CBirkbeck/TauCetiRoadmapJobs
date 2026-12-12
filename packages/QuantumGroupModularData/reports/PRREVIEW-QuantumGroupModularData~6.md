# Review of QuantumGroupModularData (pull request #5349 at bdc93db)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 29 lines changed since 810150d; the previous review had no finding, and its three small corrections and its format note are repaired: §4.1 now applies Dong–Lin–Ng Theorem II to the category with reversed braiding and inverse twist, for which `(sMat, κT)` is exactly the source's modular representation `ρ_ζ` with `ζ = κ⁻¹`; the reference entry agrees with the body; the description says what the pull request adds. There is one new small correction (the reversed braiding is already in Mathlib and in a supplier) and one format note, none blocking. Two points remain for the human reviewers; the two printed journal pages could not be read.

## C01 — The reversed braiding that §4.1 now asks to construct already exists in Mathlib and in BraidedFusionAndModularData §0.2

§4.1 (lines 296–297) says "construct its category with reversed braiding and inverse twist, preserving the spherical trace and dimensions". An implementer reading this would build the braided structure again. The pinned Mathlib has `CategoryTheory.reverseBraiding` (`Mathlib/CategoryTheory/Monoidal/Braided/Basic.lean`), the braiding `(β_ Y X)⁻¹` on the same monoidal category, and BraidedFusionAndModularData §0.2 uses the same object under the name `revBraided`. What is new here is only the ribbon part: that `θ⁻¹` is a twist for the reversed braiding, with the same pivotal structure, traces and dimensions, and the three identities `s̃ = S`, `t̃ = T`, `p⁺ = τ−`.

Smallest change: "equip it with Mathlib's `CategoryTheory.reverseBraiding` (the `revBraided` of BraidedFusionAndModularData §0.2) and prove that the inverse twist is a ribbon structure for it with the same spherical trace and dimensions", and add that section to the `*Needs:*` line of §4.1.

## N01 — Capitals used for emphasis

"of THAT reversed category" (line 301) and "the SAME (sMat,κT) lift" (line 354): ordinary lower case reads the same.

## Previous findings

The previous review, of 810150d, had no finding (no R item). Its small corrections, format note and question at this head:

- C01 — repaired: "Theorem II(i)–(iv), printed p. 2124, and §1.3, printed p. 2128, in the published version …; consumed with its modular-category and modular-representation hypotheses".
- C02 — repaired: "Prove for the reversed category that s̃=S, t̃=T and p⁺=τ− … Thus (sMat,κT) is a modular representation of THAT reversed category"; the Galois laws are transported "through this source normalization comparison".
- C03 — repaired: the description opens "Adds the new QuantumGroupModularData roadmap: Weyl-sum S and twist matrices for QuantumGroupsAtRootsOfUnity's fusion categories …" and names the folder's three files and the suppliers.
- N01 — repaired: "p. 2124", "part (ii)", "parts (i)–(ii)".
- Question (printed page) — answered by the author: the locators are said to be read from the journal version; not checkable here (below).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 4.1 reversed category: `s̃ = S`, `t̃ = T`, `p⁺ = τ−` | pointed `ℤ/3`, `θ_a = ω^(a²)`; general | reversed double braiding `ω^(−2ab)`; with the dual on `i`: `ω^(−2(−i)j) = ω^(2ij) = S_ij`; `t̃ = diag(θ⁻¹) = T`; `p⁺ = Σ d²θ⁻¹ = τ−`. General: trace of inverse double braiding of `(i*, j)` is `S_(i*, j*) = S_ij` | true | none |
| 4.1 `(sMat, κT)` is a modular representation of the reversed category | general, source (1.3), (1.4), (1.7) | `(S T)³ = τ− S²` gives `(sMat·κT)³ = κ³τ− S²/Δ³ = τ+τ− S²/Δ⁴ = sMat²`; `sMat² = C`; with `ζ = κ⁻¹`: `ζ³/p⁺ = Δ/(τ+τ−) = 1/Δ`, `ζ⁶ = τ−/τ+ = p⁺/p⁻`, so it is `ρ_ζ` | true | none |
| 4.1 `κ³ = τ+/Δ = Δ/τ−` | A₁, k = 1 | `τ+ = 1+i`, `τ− = 1−i`, `Δ = √2`: `(1+i)/√2 = √2/(1−i) = e^(πi/4)` | true | none |
| 4.1 `n = ord(κT)`, `N ∣ n ∣ 12N`, `N = ord(T)` unchanged by reversal | A₁, k = 1 | `κ = e^(πi/12)`, `κT = diag(e^(πi/12), e^(−5πi/12))`, `n = 24`; `ord(T) = ord(T⁻¹) = 4`; `4 ∣ 24 ∣ 48` | consistent | none |
| 4.1 Galois laws transported (Theorem II(iii)) | reading of the statement | `G_σ = σ(s)s⁻¹` is stated for `s = ρ(s) = sMat` itself and `t = κT`; labels of the reversed category are the same set | the law is about the README's own matrices | none |

The rows of the earlier reviews for the statements this change does not touch stand as in the previous review, of 810150d. The diff changes no Lean statement and no line of `Suggested.lean`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | QuantumGroupsAtRootsOfUnity §§2.2–2.3 | yes | yes | braiding; ribbon structure and twist |
| 4.1 | QuantumGroupsAtRootsOfUnity §§9.1–9.5 | yes | yes | 9.5 assumes `k` algebraically closed, characteristic 0, Sawin's bound, as the README says |
| 4.1 | BraidedFusionAndModularData §§3.1–3.2 | yes | yes | Gauss sums; projective modular action |
| 4.1 | ModularRepresentationCertificates §§1.3, 4.2 | yes | yes | supplied scalar lift; conditional congruence witness |
| 4.1 | ModularDataClassificationCertificates §2.1 | yes | yes | lifts, Galois symmetry and levels as hypotheses |

- Source locators checked against the text: 2 (Dong–Lin–Ng Theorem II, DLN lines 123–135; §1.3 with (1.3)–(1.7), DLN lines 289–329). Hypotheses and conventions are as the README now gives them: `s̃` with a dual on `i`, `t̃ = diag(θ)`, a modular representation is a lift of `ρ_A`.
- Library declarations opened: `CategoryTheory.reverseBraiding`, `Mathlib/CategoryTheory/Monoidal/Braided/Basic.lean` (C01).
- Supplier sections resolved on main: 12 headings in 4 roadmaps (table above), and BraidedFusionAndModularData §0.2.
- Dependency check: `depcheck: 35 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not yet listed in the merge order and is placed after its last supplier. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with three `sorry` warnings and nothing else; the file is unchanged since 810150d, so the elaborated types stand.
- Automatic checks: all passed; the bare Mathlib import is noted and not raised.
- Pull request text: title and description read against this head; nothing contradicted, nothing left unstated.

Overlap check: read BraidedFusionAndModularData, TensorGroupActionsAndEquivariantization, GenericQuantumGroupTensorCategories; one shared object, the full-centre de-equivariantization statement: owner TensorGroupActionsAndEquivariantization, this roadmap states only the quantum specialization. The reversed braiding newly named in §4.1 belongs to Mathlib (C01).

Source independence: changed passages only; 3 passages compared with 1 source (DLN), none shared beyond formulas; largest share Sawin06, 13 of 19 locators; no layer added, removed or reordered, so the contents were not compared again (independent in the earlier review).

Research link: Layers 1–2 are the modularity theorems of Sawin (2006) for quantum groups at all roots of unity; Layer 3 is Bruguières' modularization (2000) through Drinfeld–Gelaki–Nikshych–Ostrik, Proposition 4.56; §4.1 applies the congruence property and Galois symmetry of Dong–Lin–Ng (2015). Rests on the README and the three texts read.

## Not verifiable

- The published version of Dong–Lin–Ng (Algebra & Number Theory 9): the publisher's page is not a host the sources service reads; the printed pages 2124 and 2128 are unchecked. In arXiv v7 the theorem and §1.3 stand on the pages numbered 3 and 7; the theorem and section numbers were verified.
- The published version of Sawin (J. Knot Theory Ramifications 15): paywalled; only arXiv v2 was read.
- Bruguières, Math. Ann. 316: paywalled; used only as the original reference.
- Etingof–Gelaki–Nikshych–Ostrik and Chari–Pressley: not opened; cited only through the suppliers.

## Source issues

- none

## For the human reviewers

- The type-B rows and signs of §2.2 differ from the one primary source (Sawin06, Table 1 and Theorem 6) and rest on computations by the author and by two reviews; no refereed source read here states them.
- The README opens with a paragraph naming the person who chose the scope, a GitHub handle and an AI drafting tool (lines 18–21).
