# Review of LieSuperalgebras (pull request #10635 at 2eceec6)
**Verdict:** accepted

**Summary.** Accepted: this head repairs the three findings of the previous review, and a second full pass over every statement found no false or unsupported mathematics; all formulas I recomputed (the brackets and form values of §3.5 by machine for n = 1, 2, 3, the values of ρ in §3.6, the chain of §5.1, the Casimir values of §5.4, the list for gl(2|1)) agree with the text and with the Lean file. There are two small corrections and two format notes, none blocking. One thing is left for a human: no cited source could be read legally, so the locators added at this head are checked for consistency with the mathematics only, not against the texts.

## C01 — In §3.5 the form on the even plane is given by `(e_+, e_−) = 1` followed by "all other products of basis vectors in this order vanish", which read literally makes `(e_−, e_+) = 0`.

The phrase "in this order" is needed for the odd vectors, where `(f_ī, f_i) = η_i` already covers both orders. For the even pair it leaves the second product among "all other products", and a reader who takes it literally gets a form that is not symmetric on the even part. The operators of §3.5 need the value 1: for `X = ψ_i`, `v = e_−`, `w = f_ī` the defining condition of §3.4 reads `(f_i, f_ī) + η_i (e_−, e_+) = −η_i + η_i (e_−, e_+)`, which vanishes only if `(e_−, e_+) = 1` (§3.5, line 464). Writing `(e_+, e_−) = (e_−, e_+) = 1` settles it.

## C02 — The last paragraph of §4.1 proves the Weyl invariance of weight multiplicities and the highest weight of the dual from the theory of `sl_2`, although the pinned Tau Ceti has both for the semisimple summand.

`TauCeti.finrank_weightSpace_weylGroup_smul` in `TauCeti/Algebra/Lie/Weights/WeylInvariance.lean` is the invariance of multiplicities under the Weyl group, and `TauCeti.exists_isHighestWeightVector_dual` in `TauCeti/Algebra/Lie/HighestWeight/Dual.lean` gives the dual of a simple module the highest weight `−w₀λ`, both for a Lie algebra with nondegenerate Killing form, a split Cartan subalgebra and a base, which is the setting §4.1 already uses for `sp_2n`. The coordinate statements of §4.1 (lines 637–642) remain a fair target; it would save an implementer a second proof if the route and the Tau Ceti contracts named these two declarations, leaving as the work the identification of the Weyl group with the signed permutations (so `w₀ = −1` for `sp_2n`) and the passage to `gl_m ⊕ gl_n` and to the central element `Ω`.

## N01 — The README still writes its mathematics in TeX between dollar signs throughout (from the first line of the Summary on); the house style is Unicode, with ASCII in code spans and displays as indented code blocks.

## N02 — `Suggested.lean` uses the namespace `LieSuperalgebras` where the roadmaps on main use `TauCetiRoadmap.LieSuperalgebras`, and its module docstring does not carry the title form "…: target signatures".

## Verified sound

Previous findings at this head:

- R01 (no source locators): repaired. Every section now ends with a paragraph of locators or the words "derived here", e.g. §5.2 "(Kac 1978, Proposition 2.9, p. 617, for the criterion, Theorem 1, pp. 615–616, …)". The locators themselves could not be compared with the texts (see Not verifiable).
- R02 (osp classification without uniqueness): repaired. `OspAction.Iso`, `OspAction.Simple.iso_of_highest` and `OspAction.Simple.highest_unique` are declared, and `GlAction.Simple.highest_unique` beside them; all elaborate.
- R03 (signed exchange without Mathlib or MonoidalSupercategories): repaired. §0.3 now reads "The exchange … is Mathlib's `TensorProduct.gradedComm` for the family V_0, V_1, transported along the decomposition of V", the contracts cite `TensorProduct.gradedComm`, `TensorProduct.gradedComm_symm` and `GradedTensorProduct`, and Scope and ownership gives the symmetric monoidal category to MonoidalSupercategories §0.1 (which exists at that roadmap's open head under the title "Superspaces" and states exactly that structure).
- C01 (sp_2n rebuilt by hand): repaired; §4.1 cites the three Tau Ceti theorems and leaves the Cartan subalgebra, base and dominance as the work. C02 ("For these ω"): repaired, now "For typical ω". N01: not changed (N01 above). N02: docstrings added, namespace unchanged (N02 above). N03: repaired, the Lean names appear in §1.1, §3.2, §3.5, §3.6, §4.4 and §5.2.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.2 supertrace, supertranspose | matrix unit E_ab, both parities | X^T e^a = (−1)^([a]([a]+[b])) e^b; twice gives (−1)^[X]; str(id) = m−n | true | none |
| 0.3 S^N, Λ^N bases | stabiliser of a word, char ≠ 2 | swap of equal odd letters acts by −1, of equal even letters by +1; invariants exist iff no odd (resp. even) repeat | true in every characteristic ≠ 2 | none |
| 0.4 bilinear forms | dual basis, a odd | (x_a, x^a) = (−1)^[a], so second dual basis is (−1)^[a] x_a; skew nondegenerate forces dim V_1 even | true | none |
| 1.1 bracket, three parts | x=y=z=q odd | 2[q,[q,q]] = [[q,q],q] = −[q,[q,q]], so 3[q,[q,q]] = 0; Lean needs 3 ≠ 0 only | true | none |
| 1.2 three criteria | I_1 = 0; I_1 diagonal in L_+ ⊕ L_− | [I_1, L_−] = [L_+, L_−] = L_0; I_1 = 0 gives [I_0, L_1] = 0; kernel of L_0 on L_1 is an ideal | true | none |
| 1.3 Schur, even maps | eigenspace of an even map | graded and L-stable, so all of V | true | none |
| 1.5 invariant forms | kernel; two forms | kernel is an ideal; B′B⁻¹ even and commuting, scalar by 1.3 | true | none |
| 2.1 enveloping algebra | L_0 = 0 | relations xy + yx = 0, so 2x² = 0 and U = Λ(L_1) for char ≠ 2 | true | none |
| 2.2 PBW; Lean `exists_pbwBasis` | L = ⟨z, q⟩ with [q,q] = 2z; L = 0 | q² = z, basis z^k, z^k q; L = 0 gives index set one point, U = K | true; README = Lean | none |
| 2.4 Casimir | structure constants | [y, x^a] = −(−1)^([y][a]) Σ c_ab x^b; the two double sums in [y, C] cancel | true | none |
| 3.1 θ | E_iμ, E_μi | E_iμ^T = E_μi, E_μi^T = −E_iμ; θ(E_aa) = −E_ãã, so pullback weight is λ_i | true | none |
| 3.3 sl, psl | centre of even part; psl(1\|1) | (a·1, a·1) with (m−n)a = 0; psl(1\|1) abelian; Killing form −2 str·str vanishes on sl(n\|n) | true as stated (m ≠ n; n ≥ 2) | none |
| 3.4 osp(M\|2n) | M = 1, 2, 3, 4 | V_0 simple for so_M when M ≠ 2; M = 1 gives 3\|2; L_0 perfect for M ≠ 2 | true | none |
| 3.5 generators | n = 1, 2, 3 by machine | all bracket families and a_ij = −η_iη_j a_j̄ī hold; (ψ_i,φ_j) = δ, (Ω,Ω) = −1, (Ω,a) = 0, (a_ii,a_jj) = δ | true; Lean fields match term by term | C01 (wording of the form) |
| 3.6 properties 3–5, coordinates | gl general, osp general, gl(2\|2), osp(2\|2) | −Σ_(q<r)(β_q,β_r) = m+1−i−μ; i−1 and 2n+1−i; checks 0,−1,1,0 and 0,2 | true; Lean indices shifted by one correctly | none |
| 3.7 two types | central z in L_0 | acts by c on L_1, 2c on L_0; [z,z] = 0 forces z = 0; centres 1, 0, 1 | true | none |
| 4.1 even part | sp_2 ; gl_2n realisation | dim λ+1; a_ii = E_ii − E_īī has eigenvalue λ_i on the gl highest vector | true | C02 (citation) |
| 4.2 tensor product | u killed by n_+ with (1⊗ξ)u = 0 | span of (φ⊗1)u is H- and n_+-stable with ξ = 0, hence zero | true | none |
| 4.4 classification (headline) | gl(1\|1); χ_s; θ | dim 1 iff λ+ω = 0; X_aa shifts by (−1)^[a]s; E_ii acts by −Λ′_ĩ = λ_i | true | none |
| 4.5 components | natural gl(m\|n) | lowest component (0\|1,0,…), dual (0\|0,…,−1) | true | none |
| 5.1 chain | gl(2\|1), osp(2\|2) | λ_2+ω, λ_1+ω+1; −λ−ω, λ−ω+2 | true | none |
| 5.2 criterion (headline) | natural gl(m\|n), m ≥ 2; natural osp(2\|2n) | (Λ+ρ, ε_m−δ_1) = 0; n = 1: 1 and −1, dim 4; n ≥ 2: (δ−ε_2) factor 0 | true | none |
| 5.3 restriction | g = 2^level; sl(1\|1) | gXg⁻¹ = X, X/2, 2X; E has supertrace m ≠ 0 so gl = sl + KE; identity acts by λ+ω | true, m = n included | none |
| 5.4 Casimir, Γ | μ = Λ−β; gl(1\|1) | C − C_0 = −2h_ρ₁ + 2Γ; ½(β, 2Λ−β+2ρ) = (Λ+ρ,β); Γ = λ+ω on level one | true | none |
| 5.5 submodule model | weight of generator | (Λ−2ρ_1) + 2ρ_1 = Λ; (ρ_1,α) = 0 keeps dominance | true | none |
| 5.6 gl(2\|1) list | j = 0, 1; adjoint of sl(2\|1) | 4(j+1); (j+1)+j; (j+1)+(j+2); adjoint typical, 2+4+2 = 8 | true | none |
| Lean `finrank_eq_iff` (both) | 0-indexed factors | a_i + b_j + m − 1 − i − j; l_i − w + 2n − i and i − l_i − w | equal to §3.6 | none |

- Source locators checked against the text: 0 of 39 citation groups (no legal copy readable; see Not verifiable).
- Library declarations opened at the pin: 31 (11 of Mathlib, 20 of Tau Ceti), all present in the files the README names; `TensorProduct.gradedComm_of_tmul_of` confirms the sign `(−1)^(j·i)`, and `Module (ZMod 2) (Additive ℤˣ)` exists, so the family V_0, V_1 is admissible.
- Cross-roadmap citations on needs lines: none (every needs line cites Mathlib, Tau Ceti or this roadmap), so there is no table of supplier citations. The prose mentions resolve: MonoidalSupercategories §0.1, UnitaryLieSuperalgebras §2.1 (which cites §4.1 here), RepresentationTheory/LieHighestWeight on main.
- Dependency check: `depcheck: 165 roadmaps, 1140 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No change outside the roadmap folder. `metadata.toml` has `math.RT` and `core = true`.
- Elaboration: `Suggested.lean` elaborates at the pins with `sorry` as the only warning (13). All ten theorems on modules carry `IsAlgClosed K` and `CharZero K` in their elaborated types. One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy: none of the 13 theorems closes.
- Downstream use: classification (§4.4), 5 clauses: Lie superalgebra → §1.1, §§3.1, 3.5; simple graded module → §1.3, Lean `GlAction.Simple`, `OspAction.Simple`; dominant weight → Conventions, `TauCeti.IsGlDominantIntegral`, `Antitone` on ℕ; existence and exhaustion → §4.4, Lean `exists_*_simple`, `*.exists_highest`; exactly one → §4.4, Lean `*.iso_of_highest`, `*.highest_unique`.
- Downstream use: Kac's criterion (§5.2), 4 clauses: Kac module → §4.3 (README; not declared in Lean, as the module docstring says); (Λ+ρ, β) → §3.6, `glAtypicality`; positive odd roots → §3.6; simplicity → §1.3, Lean through `finrank V = 2^d · finrank top`, equivalent by §§4.3–4.5.
- Overlap check: read UnitaryLieSuperalgebras, MonoidalSupercategories, RepresentationTheory/LieHighestWeight; UnitaryLieSuperalgebras owns star operations and forms and cites this roadmap for the rest; the symmetric monoidal category of superspaces is MonoidalSupercategories §0.1's, and §0.3 here keeps only formulas on internally graded spaces; ordinary highest-weight theory is LieHighestWeight's and the library's; nothing has two owners.
- Filed text: none found.

Source independence: 0 passages compared with 0 sources (no text could be read legally); largest share Kac 1977, 12 of 39 citation groups; contents not compared with Kac 1977, whose table of contents could not be opened. The layer order is forced by the needs lines (0 → 1 → 2 → 3 → 4 → 5).
Research link: the classification and the typicality criterion are Kac's theorems (Kac 1977, 1978); the README's consumer UnitaryLieSuperalgebras uses them for the star representations of Gould and Zhang (1989, 1990). Rests on the README's references and its downstream section.
Scope: mainstream mathematics — Kac, Advances in Mathematics 26 (1977); Kac, Springer Lecture Notes in Mathematics 676 (1978); Scheunert, Springer Lecture Notes in Mathematics 716 (1979). Venues verified by resolving the three DOIs to Elsevier and Springer records; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Kac 1977, Kac 1978 and Scheunert 1979: the DOIs resolve only to paywalled publisher pages; no legal copy was found, so none of their locators (theorem numbers, pages, hypotheses) was compared with the text.
- Gould 1989 and Zhang–Gould 1990: no legal copy found (publisher pages refused or unclassified); the locators of §§3.5, 3.6, 4.3, 5.1, 5.2, 5.4 and 5.5 into them are unchecked.
- The sampled targets (0.2, 0.4, 1.1, 1.2, 1.3, 1.5, 2.1, 2.2, 3.3, 3.7, 4.1, 4.2, 4.5, 5.1, 5.3) were therefore checked by recomputation only; the table above gives the values.

Automatic checks set aside as false positives: the scan for leftover work markers flagged three equal letters x in §2.2, which is the cube of a basis vector in the confluence argument and not a marker.

## Source issues

- none

## For the human reviewers

- Not tested: no cited source could be read, so the locators added at this head, the wording and the arrangement were not compared with Kac 1977 (largest share, 12 of 39 citation groups) or any other source.
- The pull request's description offers an expert reader (an author of two cited papers) for the mathematics; he could confirm the locators into Gould 1989 and Zhang–Gould 1990, which are behind paywalls.
