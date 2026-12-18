# Review of SU2ModularInvariantClassification (pull request #6867 at 1d49cf0)
**Verdict:** needs changes

**Summary.** Needs changes, for one finding: the normalized SU(2) sine matrix, its orthogonality and the categorical type-A1 modular data (dimensions, twists, S, normalization) are already targets of QuantumGroupModularData §4.3 on main, and §§1.1 and 4.1 plan them again instead of citing it. The numerical classification itself checked out: every formula, candidate, arithmetic claim and proof step of Layers 0–3 was recomputed and agrees with Gannon's text and with direct computation. There are three small corrections and three format notes, none blocking, and nothing is left for a human to decide.

## R01 (P2) — The sine matrix, its orthogonality and the categorical A1 modular data of §§1.1 and 4.1 are already owned by QuantumGroupModularData §4.3

Two roadmaps would each ask an implementer for the same theorems, and the quantum-group supplier's own scope statement sends modular data to the other one. QuantumGroupModularData §4.3 (on main) sets ℓ = k+2, q = exp(πi/ℓ), s = exp(πi/(2ℓ)) and asks for `dₐ = sin((a+1)π/ℓ)/sin(π/ℓ)`, the unnormalized S, the normalized `sqrt(2/ℓ) sin((a+1)(b+1)π/ℓ)`, `θₐ = exp(πi a(a+2)/(2ℓ))`, `T = θ⁻¹` and "the sine orthogonality"; its `Suggested.lean` states `normalizedS_square (k) : normalizedS k * normalizedS k = 1` on `Fin (k + 1)`. With n = k+2 and the label shift a ↦ a−1 these are, entry for entry, this roadmap's S (§0.1), "S² = I" (§1.1, and `sine_square` in the Lean file), and the four displayed formulas of §4.1 (a(a+2) = (a+1)² − 1). Its §4.1 also fixes the positive square root of the global dimension, and its Layers 1–2 carry the trace comparison and modularity. QuantumGroupsAtRootsOfUnity, which §4.1 cites directly for the Hopf-link computation, says in its scope section that the S-matrix, balancing and the modularity criterion belong to "a separate modular-data roadmap".

The smallest change: in §4.1 replace "From the rank-one rules and twist compute … telescope the geometric sum … modular by the trace-S criterion" by a citation of QuantumGroupModularData §4.3 (with its §4.1 for the normalization and the sections of its Layers 1–2 that give modularity), and keep what is new here: the label shift, the relation `T = exp(πi/(2n)) T_cat⁻¹`, the transport of commutants by §0.2 and the full-centre consequence. In §1.1 cite QuantumGroupModularData §4.3 for symmetry and S² = I, keeping the positivity and the entry bound, and add it to the `*Needs:*` lines of §§1.1 and 4.1. In `Suggested.lean` keep the definition `S` (the classification needs it) and drop `sine_square`, saying in the docstring of `S` that it is the matrix `normalizedS (n - 2)` of that roadmap.

## C01 — The A/D/E Cartan matrices that §3.4 asks to construct are in Mathlib

§3.4 says "Construct the finite A/D/E Cartan matrices (diagonal 2, off-diagonal −1 precisely on the standard Dynkin edges)". Mathlib at the pin has `CartanMatrix.A`, `CartanMatrix.D`, `CartanMatrix.E₆`, `CartanMatrix.E₇`, `CartanMatrix.E₈` as integer matrices (`Mathlib/LinearAlgebra/Matrix/Cartan/Basic.lean`). An implementer following the sentence would build a second copy. Say "for Mathlib's `CartanMatrix.A (n−1)`, `CartanMatrix.D (n/2+1)`, `CartanMatrix.E₆`, `CartanMatrix.E₇`, `CartanMatrix.E₈`" and name them on the `*Needs:*` line; the eigenvalue theorem stays this roadmap's target (I recomputed it for every candidate up to n = 40, multiplicities included).

## C02 — The Sources entry credits [G] §2 with proofs it does not contain

The entry says §2 gives "(2.1)–(2.6), Lemmas 1–2 and their finite-matrix proofs". In [G] §2 Lemma 1 has a four-line sketch, Lemma 2 is stated with a reference to the author's earlier paper and no proof, and the Galois symmetry (2.5) is likewise referred elsewhere. A reader who goes to [G] for the proof of §2.2 finds none. The weighted Schur argument of §2.2 and the ℚ(ζ_4n) argument of §1.3 are the roadmap's own routes (both hold: with all four corners equal to 1 the 2×2 block of value m gives ‖Mx‖² ≥ 8m² against the bound 8, so m = 1 and the remaining entries vanish). Reword to "§2 states (2.1)–(2.6) and Lemmas 1–2, with a sketch for Lemma 1; the proofs of Lemma 2 and (2.5) are supplied in §§2.2 and 1.3 above".

## C03 — Several theorems carry no locator, and one docstring points at the wrong equation

§§1.1, 1.3, 3.1–3.4 and 4.1 give no locator at the claim, though the text has one for each: [G] (2.2) and the display after (2.4) for §1.1; (2.5)–(2.6) for §1.3; §3 (cases 1 and 2) and §3.2 for §3.1; §3.1 for §3.2; §3.3 for §3.3; the Theorem of §1 for §3.4; [EGNO] Proposition 8.13.8 for the balancing identity of §4.1. In `Suggested.lean`, `sine_square` is labelled "Gannon (2.2)", but (2.2) is the inequality S_1b ≥ S_11 > 0; orthogonality is the sentence before it. The multiplicity form of the exponent statement in §3.4 goes beyond [G] §1, which only says the exponents are the labels with M_aa ≠ 0: say that the repeated exponent is this roadmap's sharpening, or cite a source for the exponents of D_l.

## N01 — The README names a pull request number and a commit hash for its open supplier, and the hash is out of date

"Existing ground and boundaries" cites FullCentresAndModularInvariants by pull-request link and by head `3574989…`; that pull request's head is now `ab9864c…`. Cite the roadmap by name and section only.

## N02 — "Certificates checked by Lean" in §§1.4 and 3.3 reads as a computational procedure

The finite identities at n = 12, 18, 30 are a handful of exact sine values (for instance sin(π/6) − M_1,7 sin(π/6) ≥ 0 at n = 12); stating them as identities to prove, without the word certificate, would keep the text mathematical.

## N03 — Form of the two files

The README has no opening overview, no Examples or Dependencies per layer, no Checks and no supplier-contract section listing what is taken from QuantumGroupsAtRootsOfUnity, BraidedFusionAndModularData and FullCentresAndModularInvariants. In `Suggested.lean`, `Labels`, `Coefficients`, `vacuum`, `complexCoefficients`, `E6` and `E8` have no docstring, and no Lean name appears in the README, so a prose statement cannot be matched to its formal one by name.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 labels, J, S, T | n = 3…60; [G] §1 | S, T as in [G] §1; J² = id; S_Ja,b = (−1)^(b+1) S_ab to 1e−12; fixed point only a = n/2 | agrees | none |
| 0.2 physical invariant | [G] §1 three conditions; Lean `PhysicalInvariant` | same three conditions; identity physical for all n | agrees | none |
| 0.3 A, D, E matrices | n = 3…60, Lean bodies mirrored | D(4) = I; D(6) diagonal (1,0,2,0,1); D(8) row 2 has its 1 at label 6; E's at 12, 18, 30 | agrees | none |
| 0.3 control: wrong heights | E6 at 13, E7 at 19, E8 at 31, D at 7 | commutator norms 0.93, 1.23, 1.30, 1.41 | not physical, and not in the list | none |
| D convention against [G] | n = 8, printed exponent a versus a+1 | printed form: M_11 = 0, commutator 2.0; README form: M_11 = 1, commutes | README right, source misprint | source issue |
| 1.1 S² = I, S_1b ≥ S_11, entry bound | n = 3…60, all candidates | ‖S²−I‖ < 1e−9; Σ M_ab ≤ 1/S_11² in every case | true | R01 (ownership) |
| 1.2 T-selection, (2.4), corners | all candidates, n ≤ 60 | support in a² ≡ b² mod 4n; corners in {0,1}; parity rule and J-symmetry hold whenever a corner is 1 | true | none |
| 1.3 signed permutation, covariance | all ℓ coprime to 2n, all candidates, n ≤ 60 | ℓa mod 2n never 0 or n; M_ab = ε_ℓ(a)ε_ℓ(b)M_[ℓa],[ℓb] exactly | true | C02, C03 |
| 1.4 candidates physical; E7 not PSD | n = 3…60; x = e_3 − e_9 | all commutators < 1e−9, M_11 = 1; xᵀE7x = 0 + 1 − 2 = −1 | true | N02 |
| 2.1 permutation lemma | route by hand; [G] Lemma 1 | first column δ gives Σ_b M_1b S_b1 = S_11, so first row δ; (MᵀM)_11 = 1; diagonal ≥ 2 grows as 2^L | route sound | none |
| 2.2 two-current block lemma | D (n ≡ 2 mod 4) and E7, n ≤ 60; route by hand | even rows zero, odd nonzero; rows off n/2 have 1 exactly at b, Jb; Md = 2d on odd labels | true, route sound | C02 |
| 2.3 vacuum labels, `vacuum_admissible_iff` | all 3 ≤ n ≤ 2000, 0 ≤ a ≤ n+1; n = 0, 1, 2 | no mismatch for n ≥ 3; n = 0, 1 fail at a = 1, so n ≥ 3 is used; n = 2 holds | true | none |
| 2.3 gcd claims | 1244 pairs (n, a), n < 1000, a ≠ 1, n−1, a² ≡ 1 mod 4n | gcd(d,d′) = 2, dd′ = 4n, d, d′ ≥ 6 in all; triples (6,8,12), (6,20,30), (10,12,30) give a = 7, 19, 11 | true | none |
| 3.1 generic and n = 18 | by hand against [G] §3 | (n−2)² ≡ 4 mod 4n iff 4 ∣ n; 2 sin(3π/n) = 1 iff n = 18; = 2 only at n = 6 | true | C03 |
| 3.2 n = 12 | (2.4) at a = 2 | sin(π/6) + M_1,7 sin(7π/6) = ½ − ½M_1,7 ≥ 0, so M_1,7 = 1 | true | C03 |
| 3.3 n = 30 | (2.4) at a = 2, 3, 4 | a = 3: 0.618 − 0.618m ≥ 0; without J1: (x,y) = (1,0) fails at a = 4 (−0.588), (0,1) at a = 2 (−0.535) | true | C03, N02 |
| 3.4 list, count, `physical_iff_candidate` | n = 3…60 | distinct candidates: 1 for odd n and n = 4, 3 at 12, 18, 30, else 2; all symmetric | consistent | none |
| 3.4 diagonal multisets and Cartan eigenvalues | every candidate, n ≤ 40 | nullity of C − 4sin²(πm/2n) equals multiplicity of m; D(6): 1,3,3,5; E7: 1,5,7,9,11,13,17 | true | C01, C03 |
| 4.1 categorical data | n = 3, 4, 5, 8, 13 | Σd_a² = n/(2sin²(π/n)); balancing sum equals sin(πab/n)/sin(π/n) to 2e−14; S_cat/√Dim = S; T = e^(πi/2n) T_cat⁻¹ | true | R01 |
| `support_congruence` | Lean signature against §1.2 | physical M, M a b ≠ 0 gives label a² ≡ label b² mod 4n, as [G] (2.1) | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| opening text | Subfactors §9.3 | yes, on main ("Index below 4") | yes | boundary statement only |
| opening text, 4.1 | FullCentresAndModularInvariants §2.2 | yes, at the head of #6689 | yes: M_A has entries in ℕ, M_A(0,0) = 1, commutes with S and with T = θ⁻¹ | open new roadmap, named in the description |
| 4.1 | QuantumGroupsAtRootsOfUnity §§2.2–2.3 | yes, on main | yes: braiding, twist q^((λ,λ+2ρ)), s³ on Δ(ω) | gives θ_a = s^(a²−1) |
| 4.1 | QuantumGroupsAtRootsOfUnity §§9.1–9.2 | yes | yes: semisimplification, C(G,q,s) | none |
| 4.1 | QuantumGroupsAtRootsOfUnity §10.1 | yes | yes: simples T(0..ℓ−2), d_n = [n+1]_q, A_(ℓ−1) fusion rules | modular data excluded by its scope: R01 |
| 4.1 | BraidedFusionAndModularData §§1.1–1.2 | yes, on main | yes: S-data, invertible S iff nondegenerate | none |
| 4.1 | BraidedFusionAndModularData §2.1 | yes | yes: S² = dim(C) E | none |
| 4.1 | BraidedFusionAndModularData §§3.1–3.2 | yes | yes: positive square root, T = θ⁻¹ convention | none |

- Downstream use: the CIZ classification (title, target issue, §3.4), 6 clauses: n ≥ 3 → hypothesis; labels, S, T → §0.1; ℕ-matrix → `Coefficients`; physical → §0.2; candidate list → §0.3; equivalence → §3.4. In `Suggested.lean` as `physical_iff_candidate`.
- Downstream use: every full-centre coefficient matrix of the SU(2) category is a candidate (§4.1; used by SU2ModuleCategoriesAndFullCentreRealization §§3.1, 3.3), 5 clauses: category → QuantumGroupsAtRootsOfUnity §§9.2, 10.1; its modular data → QuantumGroupModularData §4.3 (R01); M_A commutes → FullCentresAndModularInvariants §2.2; scalar and inverse on T → §0.2; list → §3.4. Not statable: the pinned libraries have no tilting or full-centre carrier (searched Tau Ceti; none), and the module docstring says the comparison is left to the README.
- Source locators checked against the text: 14 in [G] (§1 problem and Theorem, (2.1)–(2.6), the corner bound, Lemmas 1–2, (3.1)–(3.4), cases 1–2, §§3.1–3.3, §4), 2 in [EGNO] (Proposition 8.13.8, §§8.13–8.16 headings).
- Library declarations opened: `CartanMatrix.A`, `.D`, `.E₆`, `.E₇`, `.E₈` (Mathlib/LinearAlgebra/Matrix/Cartan/Basic.lean); no sine-orthogonality statement found in Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 8 (table above), plus QuantumGroupModularData §§1.1–1.3, 2.1, 4.1, 4.3 and its Lean file read for R01.
- Dependency check: `depcheck: 43 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line. QuantumGroupModularData is on main and cites nothing of this roadmap, so the citation asked for in R01 makes no cycle.
- Elaboration of `Suggested.lean`: succeeds, four `sorry` warnings and nothing else. All 20 elaborated types compared with the README; no binder lost. One-tactic probe (`simp`, `rfl`, `decide`, `simp` with the definitions unfolded, `aesop`) closes none of the four theorems.
- Overlap check: read SU2ModuleCategoriesAndFullCentreRealization (#6919), FullCentresAndModularInvariants (#6689), QuantumGroupModularData, BraidedFusionAndModularData, ModularCategoryCongruenceAndGalois, ModularDataClassificationCertificates; the type-A1 sine matrix and categorical modular data are shared with QuantumGroupModularData, owner QuantumGroupModularData §4.3 (R01); the exponent multisets of §3.4 reappear in #6919 §3.2, owner this roadmap (the later roadmap cites it); the Galois law of ModularCategoryCongruenceAndGalois Layer 4 is categorical and does not state §1.3; nothing else shared.

Source independence: 16 passages compared with 2 sources, none shared; largest share G, 11 of 13 locators; contents compared with G: independent (its §2 is split over Layers 1–2 with the arithmetic of its §3, height 18 is folded into §3.1, and §§1.4, 3.4 and Layer 4 have no counterpart there).

Research link: The headline is the theorem of Cappelli–Itzykson–Zuber (1987), by the proof of Gannon (2000); the README's Layer 4 and its consumer SU2ModuleCategoriesAndFullCentreRealization use it to identify full-centre matrices of SU(2) module categories. Rests on the README and on [G] §§1 and 4.

Scope: mainstream mathematics — the classification is stated in Cappelli–Itzykson–Zuber, Commun. Math. Phys. 113 (1987) 1–26 (venue as given in Gannon's reference list) and proved in Gannon, Rev. Math. Phys. 12 (2000) 739–748 (journal reference on the arXiv listing); mathematical physics with theorems; no cited source is by the pull request's author.

## Not verifiable

- Cappelli–Itzykson–Zuber (1987): the publisher's page asks for a login; cited only for attribution, the statement was checked in [G] §1.
- The published version of [G] (Rev. Math. Phys.): not read; the README cites arXiv v2, which is the text checked.

## Source issues

- **Misprint** in G at §1, Theorem (the D invariant for n/2 even): the source says the label a is paired with J applied a times, which moves the vacuum and gives M_11 = 0; it should be J applied a+1 times, fixing odd labels and moving even ones; affects nothing.

## For the human reviewers

- none
