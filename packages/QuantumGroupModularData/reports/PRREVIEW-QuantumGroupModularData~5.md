# Review of QuantumGroupModularData (pull request #5349 at 810150d)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 58 lines changed since 9eaab83; the previous review had no finding, and its three small corrections and two format notes are all repaired: the congruence target of §4.1 now cites Dong–Lin–Ng Theorem II(i) with finite level as a conclusion, §2.3 owns the product pivotal structure, and the sentence about another roadmap's present state is gone. There are three new small corrections (the reference entry for Dong–Lin–Ng still describes the theorem as the body no longer does; the pair `(sMat, κT)` is the source's modular representation of the reversed-braiding category, not of the category itself; the description no longer says what the pull request adds) and one format note, none blocking. Two points remain for the human reviewers, and one question on a printed page.

## C01 — The reference entry for Dong–Lin–Ng still lists finite level among the theorem's hypotheses and omits part (i)

The last entry of References (lines 463–466) reads "Theorem II(ii)–(iv) … consumed with its exact finite-level and modular-representation hypotheses". §4.1 now cites part (i) as well, and says, correctly, "Finite level and cyclotomic rationality are conclusions of this theorem, not additional hypotheses". A reader who starts from the reference list is told the opposite of what §4.1 says. In the source (DLN lines 123–130) the hypotheses are a modular category over an algebraically closed field of characteristic zero and a modular representation `ρ` of it; the level `n = ord(ρ(t))` and the field `ℚ(ζ_n)` are conclusions (i) and (ii).

Smallest change: "Theorem II(i)–(iv) …; consumed with its modular-category and modular-representation hypotheses."

## C02 — In the source's conventions `(sMat, κT)` is a modular representation of the category with reversed braiding, so the hypothesis to discharge should name that category (or the generator change)

§4.1 (lines 295–297) asks to "Discharge that the actual nondegenerate quantum category is a modular category over ℂ and that (sMat,κT), with the matched source generator and normalization conventions, is its modular representation". An implementer who matches conventions literally will find that the claim fails as written for a category with a simple object not isomorphic to its dual. Dong–Lin–Ng define `s̃_ij` as the trace of the double braiding of `V_j` with `V_i*` and `t̃ = diag(θ_i)` (§1.3, DLN lines 298–301), with `(s̃ t̃)³ = p⁺ s̃²` (equation (1.3)); this README uses `S_λμ` without the dual and `T = diag(θ⁻¹)`, with `(S T)³ = τ⁻ S²`. On the pointed category of `ℤ/3` with `θ_a = ω^(a²)`: `S_ab = ω^(2ab)`, `S T S = τ⁻ T⁻¹ S T⁻¹` so `(S T)³ = τ⁻ S²` as the README states, while `s̃ = S C` and `t̃ = diag(1, ω, ω)`; `κ·diag(1, ω̄, ω̄)` is not a scalar multiple of `t̃`, so `(sMat, κT)` is not a lift of the source's projective representation of this category. It is exactly the source's `(s̃, t̃)`, rescaled, for the same category with the inverse braiding and inverse twist (there `s̃_ij = S_ij`, `t̃ = diag(θ⁻¹)`, `p⁺ = τ⁻`); equivalently it is a modular representation of the category itself composed with `s ↦ s⁻¹`, `t ↦ t⁻¹`, conjugation by `diag(1, −1)`. Either way Theorem II applies and the stated conclusions (`n = ord(κT)`, `N ∣ n ∣ 12N`, `N = ord(T)`, the field `ℚ(ζ_n)`) are unchanged, since the reversed category is modular with the same `N` and the principal congruence subgroups are stable under that conjugation.

Smallest change: after "is its modular representation" add "in the source's conventions, for the category with reversed braiding and inverse twist (the source's `s̃_ij` carries a dual on `i` and its `t̃` is `diag(θ)`)", or say that the theorem is applied after the automorphism `s ↦ s⁻¹`, `t ↦ t⁻¹`. The signed-permutation law of part (iii) cited at line 346 should be transported the same way.

## C03 — The description describes only the last round of repairs

The description opens "Addresses the non-blocking C01–C03 and N01–N02 remarks in review7635605859" and says nothing else about the pull request. A reader of the pull request is not told that it adds a new roadmap folder (a README of four layers, a `Suggested.lean` with ten declarations of which three are `sorry`'d A₁ theorems, and `metadata.toml`), nor which roadmaps it consumes. What it does say is true of this head (README only; Theorem II(i)–(ii) cited; `K_quot`; the sentence on the other roadmap removed).

Text that would be right, placed before the present paragraph: "Adds the roadmap QuantumGroupModularData: the Weyl-sum S-matrix and twist of the quantum-group fusion categories of QuantumGroupsAtRootsOfUnity, their modularity and transparent centres at all allowed root orders, ordinary modularization for intermediate lattices, and the exact fields and A₁ formulas; `Suggested.lean` states three finite A₁ identities."

## N01 — Spacing in the new locators

"part(ii)" (line 298), "parts(i)–(ii)" (line 349) and "p.2124" (line 295) lack a space.

## Questions for the author

- §4.1 gives "printed p.2124" for Theorem II(i). The text read here is arXiv v7, where the theorem stands on the page numbered 3 and no journal page is printed; the journal article begins on p. 2121. Was 2124 read from the published version? The theorem number alone is a sufficient locator if not.

## Previous findings

The previous review, of 9eaab83, had no finding (no R item). Its small corrections and format notes at this head:

- C01 — repaired: "using Dong–Lin–Ng Theorem II(i) … Discharge that the actual nondegenerate quantum category is a modular category over ℂ … Finite level and cyclotomic rationality are conclusions of this theorem". The reference entry was left behind (C01 above).
- C02 — repaired: the sentence "Its current §3.2 states the adjacent faithful-grading criterion …" is deleted; the preceding sentence stands.
- C03 — repaired: "PivotalSpherical §6.4's Deligne product of fusion categories and its simple classes"; "Construct the product pivotal structure here and prove multiplicativity of pivotal traces".
- N01 — repaired: `K_quot` in §§4.1 and 4.2; no `K_D` remains.
- N02 — repaired: "Set K=ℚ(s)" opens §4.1; "braiding and twist come from §§2.2–2.3 and descend through §9.1. Apply §9.5 over ℂ"; the `*Needs:*` line names §§2.2–2.3 and 9.1–9.5.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 4.1 level and finite order via DLN II(i) | A₁, k = 1 | `θ = 1, i`; `τ⁺ = 1+i`, `Δ = √2`, `κ = exp(πi/12)`; `κT = diag(e^(πi/12), e^(−5πi/12))`, `n = 24`; `N = 4`; `4 ∣ 24 ∣ 48` | consistent | none |
| 4.1 "finite order of κ follows by comparing κT with T" | general | `(κT)ⁿ = 1` at the unit label, `θ₀ = 1`, gives `κⁿ = 1`; `τ⁺/Δ = κ³` | true | none |
| 4.1 `(S T)³ = τ⁻ S²`, `κ³ = τ⁺/Δ` | pointed `ℤ/3`, `θ_a = ω^(a²)` | `S T S = τ⁻ T⁻¹ S T⁻¹`; `(sMat·κT)³ = κ³ τ⁻ S²/Δ³ = S²/Δ²` iff `κ³ = Δ/τ⁻ = τ⁺/Δ` | true in the README's conventions | none |
| 4.1 `(sMat, κT)` as the source's modular representation | pointed `ℤ/3` | source: `s̃ = S C`, `t̃ = diag(1, ω, ω)`; README: `S`, `κ·diag(1, ω̄, ω̄)`; equal to the source's pair for the reversed braiding | conclusions unchanged; wording | C02 |
| 4.1 fusion multiplicities of `C_K` | supplier 9.5 hypotheses | 9.5 assumes `k` algebraically closed; `ℚ(s)` is not; README applies it over ℂ and transports through the scalar extension | correct use | none |
| 2.3 product traces | A₁ k=1 ⊠ A₁ k=1 | `S = [[1,1],[1,−1]]`, `det = −2`; Kronecker square has `det = 16`; `d = 1·1`; `Δ² = 4 = 2·2` | multiplicative, nondegenerate | none |

The rows of the earlier reviews for the statements this change does not touch stand as in the previous review, of 9eaab83. The diff changes no Lean statement and no line of `Suggested.lean`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | BraidedFusionAndModularData §0.2 | yes | yes | braided Deligne product |
| 2.3 | PivotalSpherical §6.4 | yes | yes | the product and its simple classes, as now described; traces are targets here |
| 2.3 | FiniteTensorAndExactModuleCategories | yes | yes | finite Deligne product |
| 3.3 | TensorGroupActionsAndEquivariantization §§2.1, 3.2, Layer 3 | yes | yes | unchanged citations; the removed sentence was the only change |
| 3.3 | ConcreteFusionCategories §§2.1–2.2; BraidedFusionAndModularData §1.2 | yes | yes | unchanged |
| 4.1 | QuantumGroupsAtRootsOfUnity §§2.2–2.3 | yes | yes | braiding on `Rep_q(G)`; ribbon twist `q^((λ,λ+2ρ))` |
| 4.1 | QuantumGroupsAtRootsOfUnity §9.1 | yes | yes | residue field `k` hypothesis; braided, spherical and ribbon structures descend |
| 4.1 | QuantumGroupsAtRootsOfUnity §§9.2–9.4 | yes | yes | definition for every field; alcove labels and `d_λ ≠ 0` in characteristic 0 under Sawin's bound |
| 4.1 | QuantumGroupsAtRootsOfUnity §9.5 | yes | yes | Kac–Walton formula; algebraically closed, characteristic 0, Sawin's bound, as the README says |
| 4.1 | BraidedFusionAndModularData §§3.1–3.2; ModularRepresentationCertificates §§1.3, 4.2; ModularDataClassificationCertificates §2.1 | yes | yes | unchanged; as described they consume witnesses |
| 4.2 | QuantumEnvelopingAlgebras §3.2 | yes | yes | unchanged; only the field's name changed in this section |

- Source locators checked against the text: 1 new (Dong–Lin–Ng Theorem II(i)–(ii), DLN lines 123–130), with the source's conventions at DLN lines 298–329; statement and hypotheses as the README now gives them. The printed page is not verified (question above).
- Supplier sections opened on main: QuantumGroupsAtRootsOfUnity 2.2, 2.3, 9.1–9.5; PivotalSpherical 6.4.
- Dependency check: `depcheck: 38 roadmaps, 168 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with three `sorry` warnings and nothing else; the file is unchanged since the previous head, so the elaborated types stand.
- Automatic checks: all passed; the bare Mathlib import is noted and not raised.
- Pull request text: title and description read against this head; nothing contradicted; C03.

Overlap check: read BraidedFusionAndModularData, TensorGroupActionsAndEquivariantization (main and its open revisions), GenericQuantumGroupTensorCategories; one shared object, the full-centre de-equivariantization statement: owner TensorGroupActionsAndEquivariantization, and this roadmap states only the quantum specialization and no longer describes that roadmap's present state.

Source independence: changed passages only; 3 passages compared with 1 source (DLN), none shared beyond formulas; largest share Sawin06, 13 of 19 locators; no layer added, removed or reordered, so the contents were not compared again (independent in the earlier review).

Research link: Layers 1–2 are the modularity theorems of Sawin (2006) for quantum groups at all roots of unity; Layer 3 is Bruguières' modularization (2000) through Drinfeld–Gelaki–Nikshych–Ostrik, Proposition 4.56; §4.1 applies the congruence property and Galois symmetry of Dong–Lin–Ng (2015). Rests on the README and the three texts read.

## Not verifiable

- The published version of Dong–Lin–Ng (Algebra & Number Theory 9): not read; the printed page 2124 is unchecked, the theorem was read in arXiv v7.
- The published version of Sawin (J. Knot Theory Ramifications 15): paywalled; only arXiv v2 was read.
- Bruguières, Math. Ann. 316: paywalled; used only as the original reference.
- Etingof–Gelaki–Nikshych–Ostrik and Chari–Pressley: not opened; cited only through the suppliers.

## Source issues

- none

## For the human reviewers

- The type-B rows and signs of §2.2 differ from the one primary source (Sawin06, Table 1 and Theorem 6) and rest on computations by the author and by two reviews; no refereed source read here states them.
- The README opens with a paragraph naming the person who chose the scope, a GitHub handle and an AI drafting tool (lines 18–21).
