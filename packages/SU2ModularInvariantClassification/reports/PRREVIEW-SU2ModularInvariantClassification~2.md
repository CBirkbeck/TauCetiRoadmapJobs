# Review of SU2ModularInvariantClassification (pull request #6867 at 5e8397d)
**Verdict:** accepted

**Summary.** Accepted: no finding. The finding of the previous review is repaired (the sine matrix, its orthogonality and the categorical A1 data are now taken from QuantumGroupModularData §4.3), and so are its three small corrections and three format notes. Every formula, candidate, arithmetic claim and proof step of Layers 0–4 was recomputed and agrees with Gannon's text and with direct computation. There are two small corrections and two format notes, none blocking, and nothing is left for a human to decide.

## C01 — Two sentences of the supplier contracts describe sections by what they do not contain

A reader who opens the cited sections to find what the contract names will not find it there. Under "From BraidedFusionAndModularData" the text says "§2.1 supplies normalized modular data with inverse-twist T; §§3.1–3.2 supply modular-invariant coefficient identities used by the full-centre supplier". On main, BraidedFusionAndModularData §2.1 is the square identity `S² = dim(C) E` and the inverse of S; the positive square root that normalizes S is fixed in its §3.1, and the inverse-twist convention with the relations `(ST)³ = τ⁻ S²`, `S⁴ = dim(C)² I` is its §3.2. Neither §3.1 nor §3.2 states an identity about modular-invariant coefficient matrices. Under "From QuantumGroupsAtRootsOfUnity", "§§9.1–9.2 supply the negligible quotient and alcove simples": §9.2 gives the simples as the tilting modules of nonzero quantum dimension, the alcove description is its §9.3, and the rank-one list `T(0), …, T(ℓ−2)` that §4.1 uses is in its §10.1.

The `*Needs:*` line of §4.1 is right as it stands (everything §4.1 uses is in the sections it lists). Only the two descriptions need rewording: "§2.1 supplies the square identity and the inverse of S; §3.1 the positive square root of the global dimension; §3.2 the inverse-twist T and the modular relations", and "§§9.1–9.2 supply the negligible quotient and its simple objects; §10.1 the rank-one simples and tensor rule".

## C02 — Two route sentences of Layer 3 name symmetries that do not give the step they are credited with

An implementer who follows the sentence gets stuck at entries the named tools leave free. In §3.2 (line 312): "Signed Galois covariance for ℓ = 5,7,11 determines the {1,7} and {5,11} blocks and the vanishing rows." At n = 12 the covariance of §1.3 says nothing about, for instance, the entry at (6,6): ℓ·6 mod 24 is 6 or 18 for each of ℓ = 5, 7, 11, so [ℓ6] = 6 and the relation reads M_6,6 = M_6,6. In [G] §3.1 the vanishing rows and columns come from the vacuum positivity identity (2.4), which is §1.2 here. In §3.1 (line 295): "Use the J and Galois symmetries to recover exactly E7." The fixed-point entry M_9,9 is left free by both (J9 = 9, and [ℓ9] = 9 for every ℓ coprime to 36); it is the weight equation of row 9, sin(π/6) + sin(5π/6) + M_9,9 = 2, that gives M_9,9 = 1, and the rows of the other odd labels come from the T-selection rule with §2.2, since a² ≡ 81 mod 72 only for a = 3, 9, 15 ([G] §3.2).

Both `*Needs:*` lines already list §1.2 and, for §3.1, §2.2. The smallest change is in the two sentences: in §3.2, "…determines the {1,7} and {5,11} blocks; vacuum positivity (§1.2) determines which rows and columns vanish"; in §3.1, "Use the T-selection rule and §2.2 for the remaining odd rows, and the weight equation of row 9 for M_9,9, to recover exactly E7".

## N01 — The module docstring does not say which carrier the Layer 4 theorem lacks

It says the categorical comparison "is specified in README 4.1" and is not replaced by a stand-in. One clause naming what is missing at the pins (the semisimplified SL₂ tilting category and the full centre of an algebra, neither of which the pinned Tau Ceti has) would complete it.

## N02 — The reference entry for [G] gives the arXiv version only

The paper is published as Rev. Math. Phys. 12 (2000), 739–748 (doi:10.1142/S0129055X00000265); adding it beside the arXiv link, with a word that the numbering cited is that of arXiv v2, helps a reader who holds the journal version.

## Verified sound

Earlier findings at this head: R01 repaired (§1.1 opens "Reindex QuantumGroupModularData §4.3 at k = n−2 … to obtain symmetry and S² = I"; §4.1 "Consume QuantumGroupModularData §4.3 for the fusion, spherical, ribbon and modular comparison"; the orthogonality theorem is gone from `Suggested.lean` and the docstring of `S` names `normalizedS (n - 2)`). C01 repaired (§3.4 uses Mathlib's `CartanMatrix.A`, `.D`, `.E₆`, `.E₇`, `.E₈`). C02 repaired (the [G] entry now says "§2 states (2.1)–(2.6) and Lemmas 1–2, with a sketch for Lemma 1"). C03 repaired (locators at §§1.1, 1.3, 3.1–3.4, 4.1; the multiplicity statement is marked as the roadmap's sharpening). N01–N03 repaired (no pull-request reference, no "certificates", overview, layer Examples and Dependencies, Checks, supplier contracts, docstrings on every declaration).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 labels, J, S, T | n = 3…60; [G] §1 (G line 29–34) | S, T as printed in [G]; ‖S² − I‖ < 1e−9; J fixed point only n/2 | agrees | none |
| 0.2 physical invariant; scalar/inverse rule | [G] §1 three conditions; Lean `PhysicalInvariant` | same three conditions; commutant of cT⁻¹ equals that of T | agrees | none |
| 0.3 A, D, E matrices | Lean bodies by `decide`; n = 3…60 | `D 4 = 1`; `D 8` sends label 2 to 6; `D 6` has 2 at (3,3); E7: (3,9) = 1, (3,3) = 0, (9,9) = 1 | agrees | none |
| 0.3 control: wrong heights | E6 at 13, 14; E7 at 19; E8 at 31; D at 7 | commutator norms 0.93, 1.56, 1.23, 1.30, 1.41 | not physical, and absent from the list | none |
| D convention against [G] | n = 8, exponent a versus a+1 | printed form: M_11 = 0, commutator 2.0; README form: M_11 = 1, commutes | README right; source misprint | source issue |
| 1.1 S_1b ≥ S_11 > 0, entry bound | n = 3…60, all candidates | Σ M_ab ≤ 1/S_11² in every case; (2.2) and the display after (2.4) at G lines 96, 112–118 | true | none |
| 1.2 `support_congruence`, (2.4), corners | all candidates n ≤ 60; by hand | support in a² ≡ b² mod 4n; 1 ≡ (n−1)² mod 4n iff n ≡ 2 mod 4; corner rule as G lines 123–138 | true | none |
| 1.3 signed permutation, covariance | every ℓ coprime to 2n, all candidates, n ≤ 60 | ℓa mod 2n never 0 or n; M_ab = ε_ℓ(a)ε_ℓ(b)M_[ℓa],[ℓb] exactly; σ_ℓ(i) = ±i gives the global sign | true | none |
| 1.4 candidates physical; E7 not PSD | n = 3…60; x = e_3 − e_9 | worst commutator 1.6e−14, M_11 = 1; xᵀE7x = 0 + 1 − 2 = −1 | true | none |
| 2.1 permutation lemma | route by hand; G lines 146–153 | first column δ gives Σ_b M_1b S_b1 = S_11, so first row δ; (MᵀM)^L has vacuum entry 1; diagonal 2 grows as 2^L | route sound | none |
| 2.2 two-current block lemma | D (n ≡ 2 mod 4), E7; route by hand | column sum S_1a(1 + (−1)^(a+1)) = 0 for even a; Md = 2d; block of value m gives ‖Mx‖² ≥ 8m² ≤ 8 | true, route sound | none |
| 2.3 `vacuum_admissible_iff` | all 3 ≤ n < 1200, 0 ≤ a ≤ n+1; n = 0, 1, 2 | no mismatch for n ≥ 3; n = 0, 1 fail at a = 1, so `3 ≤ n` is used | true | none |
| 3.1 generic and n = 18 | by hand against G lines 240–262; n = 4…400 | (n−2)² ≡ 4 mod 4n iff 4 ∣ n; 2 sin(3π/n) ∈ {1, 2} only at n = 18, 6; M_9,9 = 2 − ½ − ½ = 1 | true | C02 |
| 3.2 n = 12 | (2.4) at a = 2; Galois at label 6 | ½ − ½M_1,7 ≥ 0; [ℓ6] = 6 for ℓ = 5, 7, 11, so M_6,6 unconstrained by §1.3 | theorem true; one route sentence off | C02 |
| 3.3 n = 30 | (2.4) at a = 2, 3, 4 on labels 1, 11, 19, 29 | a = 3: 0.309(2 − 2m) ≥ 0; without J1: x + y ≤ 1, (1,0) fails at a = 4 (−0.588), (0,1) at a = 2 (−0.535) | true | none |
| 3.4 `physical_iff_candidate`, count | n = 3…60 | distinct candidates: 1 for odd n and n = 4, 3 at 12, 18, 30, else 2; all symmetric | consistent | none |
| 3.4 diagonal multisets and Cartan eigenvalues | A, D for n ≤ 40, E6, E7, E8; power sums tr(Cᵏ), k ≤ rank | equal to Σ(4 sin²(πm/2n))ᵏ; D4: 1,3,3,5; controls (E7 with 3 for 9; D4 as 1,3,5,5) fail | true | none |
| 4.1 categorical data | n = 3, 4, 7, 12 | Σd_a² = n/(2 sin²(π/n)); balancing sum equals S_cat to 2e−14; S_cat/√Dim = S; T = e^(πi/2n)·diag(θ) | true | C01 |
| 4.1 against QuantumGroupModularData §4.3 | label shift a ↦ a−1, ℓ = n | a(a+2) ↦ a² − 1; sqrt(2/ℓ) sin((a+1)(b+1)π/ℓ) ↦ S_ab; no extra generators for A1 in its §2.2 (D = 1 divides ℓ) | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| opening text | Subfactors §9.3 | yes, on main ("Index below 4") | yes | boundary statement only |
| 1.1 | QuantumGroupModularData §4.3 | yes, on main | yes: normalized sine matrix on labels 0…k, "the sine orthogonality"; symmetry is evident from the formula | k = n − 2 |
| 4.1 | QuantumGroupModularData Layers 1–2 | yes | yes: trace comparison (§1.1), twist (§1.2), modularity with no extra generators (§2.2) | A1 has none |
| 4.1 | QuantumGroupModularData §§4.1, 4.3 | yes | yes: positive Δ; d, S, θ, T = θ⁻¹, fusion rule, category comparison | none |
| 4.1 | QuantumGroupsAtRootsOfUnity §§2.2–2.3 | yes, on main | yes: braiding, ribbon twist q^((λ,λ+2ρ)) | none |
| 4.1 | QuantumGroupsAtRootsOfUnity §§9.1–9.2 | yes | yes: semisimplification, C(G, q, s) | contract wording: C01 |
| 4.1 | QuantumGroupsAtRootsOfUnity §10.1 | yes | yes: simples T(0…ℓ−2), d_n = [n+1]_q, A_(ℓ−1) rules | none |
| 4.1 | BraidedFusionAndModularData §§1.1–1.2 | yes, on main | yes: S-data, invertible S iff nondegenerate | none |
| 4.1 | BraidedFusionAndModularData §2.1 | yes | yes: S² = dim(C) E | contract wording: C01 |
| 4.1 | BraidedFusionAndModularData §§3.1–3.2 | yes | yes: positive square root, inverse-twist T | contract wording: C01 |
| opening text, 4.1 | FullCentresAndModularInvariants §2.2 | yes, at the head of its open pull request (new roadmap, named in the description) | yes: entries in ℕ, M_A(0,0) = 1, S M_A = M_A S, T M_A = M_A T, dual-index convention | simples are self-dual here |

- Downstream use: the CIZ classification (title, summary, §3.4), 6 clauses: n ≥ 3 → hypothesis; labels, S, T → §0.1; ℕ-matrix → `Coefficients`; physical → §0.2; candidate list → §0.3; equivalence → §3.4. In `Suggested.lean` as `physical_iff_candidate`.
- Downstream use: every full-centre coefficient matrix of the SU(2) category is a candidate (§4.1; consumed by SU2ModuleCategoriesAndFullCentreRealization, which cites §§0.1–0.2, 3.1–3.4 and 4.1), 5 clauses: category → QuantumGroupsAtRootsOfUnity §§9.2, 10.1; its modular data → QuantumGroupModularData §4.3; M_A commutes → FullCentresAndModularInvariants §2.2; scalar and inverse on T → §0.2; list → §3.4. Not statable at the pins (no tilting or full-centre carrier in the pinned Tau Ceti); the module docstring leaves it to the README (N01).
- Source locators checked against the text: 14 in [G] (§1 problem and Theorem, (2.1)–(2.6), the display after (2.4), the corner bound, Lemmas 1–2, (3.1)–(3.4), cases 1–2, §§3.1–3.3), 2 in [EGNO] (Proposition 8.13.8, printed p. 225; the titles of §§8.13–8.16).
- Library declarations opened: `CartanMatrix.A`, `.D`, `.E₆`, `.E₇`, `.E₈` (Mathlib/LinearAlgebra/Matrix/Cartan/Basic.lean); no declaration of the classification, of the sine matrix or of its orthogonality in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 11 (table above).
- Dependency check: `depcheck: 44 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: succeeds, three `sorry` warnings and nothing else. The three elaborated theorem types were compared with the README (no binder lost). One-tactic probe (`simp`, `rfl`, `decide`, `omega`, `aesop`, `simp` with the definitions unfolded) closes none of the three theorems.
- Pull request text against the head: 15 targets, three admitted theorems, the supplier head named for FullCentresAndModularInvariants, the toolchain and Mathlib pin, and the paragraph of review corrections all agree with the head.
- Overlap check: read SU2ModuleCategoriesAndFullCentreRealization, TypeAFusionReconstruction, FullCentresAndModularInvariants, QuantumGroupModularData, ModularCategoryCongruenceAndGalois, BraidedFusionAndModularData; the type-A1 sine matrix and categorical modular data are owned by QuantumGroupModularData §4.3 and cited here; the general full-centre matrix is owned by FullCentresAndModularInvariants §2.2 and cited here; the numerical classification is owned here and cited by SU2ModuleCategoriesAndFullCentreRealization; nothing else shared.

Source independence: 17 passages compared with 2 sources, none shared; largest share G, 13 of 14 locators; contents compared with G: independent (its §2 is split over Layers 1 and 2 with the arithmetic of its §3; its §3.2 is folded into §3.1; §§1.4, 3.4 and Layer 4 have no counterpart; the order of the layers is forced by the `*Needs:*` lines of §§2.1–2.3 and 3.1–3.4).

Research link: The headline is the theorem of Cappelli–Itzykson–Zuber (1987), by the proof of Gannon (2000); Layer 4 and its consumer SU2ModuleCategoriesAndFullCentreRealization use it to identify full-centre matrices of SU(2) module categories. Rests on the README and on [G] §§1 and 4.

Scope: mainstream mathematics — the classification is stated in Cappelli–Itzykson–Zuber, Commun. Math. Phys. 113 (1987) 1–26, and proved in Gannon, Rev. Math. Phys. 12 (2000) 739–748 (both venues verified in the Crossref records of their DOIs); [EGNO] is AMS, 2015; mathematical physics with theorems; no cited source is by the pull request's author.

## Not verifiable

- Cappelli–Itzykson–Zuber (1987): behind the publisher's login; cited for attribution only, and the statement was checked in [G] §1.
- The published version of [G] (Rev. Math. Phys.): not read; the README cites arXiv v2, which is the text checked.

## Source issues

- **Misprint** in G at §1, Theorem (the D invariant for n/2 even): the source says the label a is paired with J applied a times, which moves the vacuum and gives M_11 = 0; it should be J applied a+1 times, fixing odd labels and moving even ones; affects nothing.

## For the human reviewers

- none
