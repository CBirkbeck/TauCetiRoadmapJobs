# Review of SymmetricFunctions (pull request #6060 at abb8baf)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 893 changed lines since `d091f12`. Every added or changed passage of `README.md` (§§1.6–1.7, 2.2, 2.5, 3.5, 3.6, 4.8, 5.6, Layer 6, the scope and supplier sections) and every added declaration of `Suggested.lean` was read, computed on small cases and elaborated; the mathematics of the new statements is sound and no layer or item of the roadmap on `main` is removed. Changes are needed for two findings, neither about a stated identity: the Lean statement of MacMahon's box formula now rests on a `Fintype` instance whose body is `sorry`, reached through an import of another roadmap's module, and §1.7 makes SymmetricPolynomialsAndBinaryForms a supplier although that roadmap already consumes this one. There are two small corrections (one on untouched text), one format note and one question; the humans are told that Stanley's second volume could not be read.

## R01 (P2) — The Lean statement of MacMahon's box formula now sums over a `Fintype` instance that is `sorry`, through an import of another roadmap's module

`sum_planePartition_mul_prod` (`Suggested.lean`, lines 259–264) was stated on `main` over the antitone maps `Fin a × Fin b → Fin (c + 1)`, a native carrier with a real `Fintype`. The head restates it as a sum over `{π : PlanePartition // π.IsInBox a b c}` and adds `import TauCetiRoadmap.PlanePartitions.Suggested` (line 16). In `TauCetiRoadmap/PlanePartitions/Suggested.lean` the instance `Fintype {π : PlanePartition // π.IsInBox a b c}` has the body `sorry` (lines 232–233), and so has `boxEquiv` (lines 237–239). The index set of the sum is therefore sorried data: the acceptance test for §3.5 is no longer a statement about objects that exist at the pins, and the file no longer depends on Mathlib and Tau Ceti alone, as the acceptance test of a roadmap must. The pull request's description says of every `Suggested.lean` that "definitions have real bodies"; for the carrier this statement uses, that is not so.

The smallest repair is in the Lean file only: restore the statement of `main` over `(univ : Finset (Fin a × Fin b → Fin (c + 1))).filter Antitone` with `∑ p, (π p : ℕ)` as the size, drop the import of line 16, and keep in the docstring the sentence that PlanePartitions §1.3 identifies these maps with the plane partitions in the box. The README's §3.5 and its citation of PlanePartitions §§1.1 and 1.3 can stay as they are.

## R02 (P2) — §1.7 makes SymmetricPolynomialsAndBinaryForms a supplier, but that roadmap is a consumer of this one

Supply between two roadmaps runs one way. On `main`, SymmetricPolynomialsAndBinaryForms takes Newton's identity for the `h_k` from this roadmap: its §2.2 has "*Needs:* 2.1; [SymmetricFunctions] 1.4 with [SchurWeyl] 7.5", and its supplier contracts have a subsection "From [SymmetricFunctions]". The head adds the reverse edge: the *Needs:* line of §1.7 cites "SymmetricPolynomialsAndBinaryForms §1.1 for the presentation of `Λ_d` by `h_1, …, h_d` and §1.2 for the presentation by `p_1, …, p_d`", the Dependencies of Layer 1 say "§1.7 uses SymmetricPolynomialsAndBinaryForms §§1.1–1.2", and a subsection "From TauCetiRoadmap.SymmetricPolynomialsAndBinaryForms" is added. The two roadmaps now cite each other, so neither can be placed before the other. (The cited sections exist and state the two presentations; the defect is the direction.)

§1.7 does not need the edge. The `h_μ` basis follows from what §1.7 itself proves: `ω_d` is an involutive algebra automorphism of `Λ_d` with `ω_d(e_μ) = h_μ` for μ with parts at most d, so it carries the `e_μ` basis to the `h_μ`; the relation between the `e_k` and `h_k` it uses is `TauCeti.sum_range_hsymm_mul_neg_one_pow_mul_esymm` at the pin. The `p_μ` basis over a ℚ-algebra follows from Mathlib's Newton identity `MvPolynomial.psum_eq_mul_esymm_sub_sum`, which is triangular with diagonal entries `± k`, or from `TauCeti.adjoin_psum_Icc_eq_symmetricSubalgebra` with a count of ranks. Replace the two citations in the *Needs:* line by these declarations, and remove the sentence in the Dependencies and the "From TauCetiRoadmap.SymmetricPolynomialsAndBinaryForms" subsection.

## C01 — The description does not say that the change gives this roadmap two new suppliers

The description's bullet for SymmetricFunctions lists the new sections and says §3.5 is "restated on PlanePartitions' carrier", but a reader is not told that the roadmap now has supplier contracts with PlanePartitions and SymmetricPolynomialsAndBinaryForms, nor that its `Suggested.lean` imports the module of PlanePartitions. After the repairs of R01 and R02 one sentence suffices: "§3.5 cites PlanePartitions §§1.1 and 1.3 for the carrier (a new supplier)".

## C02 — Untouched text: `Suggested.lean`, Layer 5, restates two declarations the pinned Tau Ceti has

`IsQuasisymmetric` (lines 281–283) has the same body as `MvPolynomial.IsQuasisymmetric` in `TauCeti/RingTheory/MvPolynomial/Quasisymmetric/Basic.lean`, and the sanity check `isQuasisymmetric_of_isSymmetric` (lines 287–289) is `MvPolynomial.IsSymmetric.isQuasisymmetric` of the same file, proved there. For a separate pull request: use the library predicate in the remaining statements, drop the two restatements from the Lean file, and name the two declarations in §5.1 on an `*In Tau Ceti:*` line; the README item stays.

## N01 — The Axiom pointer of §1.6 reads as two files inside `SymmetricFunction/Cauchy/`

At commit 21382f1 `CauchyIdentity.lean` and `DualCauchyIdentity.lean` lie in `EnumerativeCombinatorics/SymmetricFunction/`, beside the directory `Cauchy/` (which holds `Kernel.lean`, `KernelProduct.lean`, `DualKernelProduct.lean`, `Exp.lean`, `ExpFormula.lean`, `PowerSum.lean`). Writing the two paths in full would spare the reader a missing file.

## Questions for the author

- §2.5 cites Stanley, Corollary 7.15.3, for both `s_ν h_μ = Σ_λ K_(λ/ν, μ) s_λ` and `s_ν e_μ = Σ_λ K_(λᵗ/νᵗ, μ) s_λ`. In the Axiom file the README points at, the declaration labelled as Corollary 7.15.3 is the `e_μ` form only, with equation (7.59), and the pairing of `h_μ` with a skew Schur function carries a separate label for p. 338. Is the `h_μ` form part of Corollary 7.15.3, or an equation next to it? I could not read the book to check.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| §1.6 coefficients of `K`, `K′`; Lean `coeff_cauchyKernel`, `cauchyKernel` | `x_0 x_1 y_0 y_1`; `x_0² y_0²`; `v = 0`; odd total degree | 2 matrices = `Σ_λ K_(λ,(1,1))² = 1 + 1`; 1 in `K` (matrix `(2)`), 0 in `K′`; 1 = 1; `κ(C_⌊deg/2⌋)` has no term of odd degree, 0 = 0 matrices | true |
| Lean `killCompl_cauchyKernel_mul_prod`, `killCompl_dualCauchyKernel` | `d = e = 1`; `d = e = 0` | `(1 − x_0 y_0)⁻¹ · (1 − x_0 y_0) = 1`, `1 + x_0 y_0`; constant coefficient 1 against the empty product 1 | true |
| §1.6 `κ` injective over every ring | basis `m_λ ⊗ m_μ` | images `m_λ(x) m_μ(y)` have pairwise disjoint monomial supports | true |
| §1.7 `ω_d` involution, `ω_d(h_k) = e_k`, `ω_d(p_k)`; Lean `finiteOmega_*` | `d = 2, k = 2`; `d = 1, k = 2`; `k = 0` | `ω_2(e_1² − e_2) = h_1² − h_2 = x_0 x_1 = e_2`; `ω_1(h_2) = x² ≠ 0 = e_2` and `ω_1(p_2) = p_2 ≠ −p_2` unless `2 = 0`; `1 = 1` | true; both bounds needed |
| §1.7 bases; Lean `exists_basis_esymmPart`, `exists_basis_hsymmPart` | `d = 2`, degree 2; `d = 1`, degree 2; `d = 0` | `{e_2, e_1²}`, `{h_2, h_1²}`; only `(1,1)`, giving `x²`; only the empty partition, `Λ_0 = R` | true |
| §2.2 multiplication form of the rim-hook rule | `μ = (1)`, `r = 2` | `s_1 (s_2 − s_11) = (s_3 + s_21) − (s_21 + s_111) = s_3 − s_111`; heights 0 and 1, `(2,1)/(1)` not connected | true |
| §2.5 `s_ν h_μ`, `s_ν e_μ` | `ν = (1)`, `μ = (2)` | `s_1 h_2 = s_3 + s_21`, `K = 1, 1, 0` for `(3), (2,1), (1,1,1)`; `s_1 e_2 = s_21 + s_111`, transposed `K = 1, 1`, and 0 for `λ = (3)` | true |
| §3.5 restated on the PlanePartitions carrier | `a = b = c = 1`; `c = 0` | `(1 + q) · [1] = [2]`; one plane partition, equal products | true; see R01 for the Lean |
| §3.6 `m_μ(1ⁿ)`; Lean `eval_one_msymm_mul` | `μ = (2,1), n = 3`; `μ = ∅` | `6 · 1! · (1!·1!) = 3!`; `1 · n! · 1 = n!` | true |
| §3.6 content polynomial | `λ = (2,1)`, `n = 0, 1, 2, 3` | `X(X+1)(X−1)/3 = 0, 0, 2, 8`; `s_21(1ⁿ) = 0, 0, 2, 8` | true, also at `n = 0` |
| §3.6 Aitken's formula | `(2,1)/(1)`, `l = 2`; `μ = ∅` | `det [[1, 1/6], [0, 1]] = 1`, `2!·1 = 2`; `det [[1/2, 1/6], [1, 1]] = 1/3`, `3!/3 = 2`; reading `1/(−1)!` as 1 gives `5/3` | true |
| §3.6 `ex` on `Λ̂`, `ex_q` | `h_n`, `e_n`, `n = 2` | `ex(Ω) = Σ tⁿ/n!`; `(1−q)² t² /((1−q)(1−q²)) = t²/(1+q)`; `e_2`: `q t²/(1+q)` | true |
| §4.8 cycle index of an action, orbit count | rotations of a square, `c = 2`; trivial action of a group of order 3 | `2⁴ + 2 + 2² + 2 = 24 = 4·6`; `3 cⁿ = 3 · cⁿ`, `Z = p_1ⁿ` (image trivial) | true |
| §5.6 rank, image of ι, ribbon coordinates | `n = 3`; `h_2`; `s_21`; `M_(2,1)` | ranks 4 and 3; `⟨h_2, h_2⟩ = 1`, `⟨h_2, e_2⟩ = 0`; both ribbons of `(2,1)`, `(1,2)` are `s_21`; coordinates 1 and 0 | true |
| Conventions: wreath multiplication, imprimitive action, cycle product | `(f,v)(g,u)` on `(i,b)`; `w²` | `(v u i, f(vui) g(ui) b)` both ways; base of `w²` at i is `f(i) f(v⁻¹ i)`; agrees with `PermutationWreathProduct.mul_left`, `imprimitiveToPerm_apply` at the pin | true |
| §6.1 image = normalizer of the fibre subgroup, all ι, κ; Lean `range_imprimitiveToPerm_eq_normalizer` | `|κ| = 0`; `|κ| = 1`; `|κ| ≥ 2`; `k = m = 2` | both trivial; both everything; orbits of the fibre subgroup are the fibres; order 8 = normalizer of `⟨(0 1),(2 3)⟩`, `(1 2)` outside | true |
| §6.1 cycle type; Lean `parts_partition_imprimitiveToPerm` | `v` swap, `f = (1, swap)`; κ empty | `0→3→1→2→0`, one 4-cycle; cycle product the swap, part `2·2` (same from either representative); both sides empty | true |
| §6.1 injectivity needs `k ≥ 1` | `k = 0, m = 2` | wreath product of order 2, `Perm (Fin 2 × Fin 0)` trivial | true |
| §6.2 character of `σ ≀ τ`; Lean `character_wreathRep` | D trivial, `dim M = 2`, swap; order of the cycle product | trace of the swap on `M ⊗ M` is 2, not 4; `f(i) f(v⁻¹ i) ⋯` is the order of `Representation.trace_wreathTensor` at the pin | true |
| §6.2 base-group sum; Lean `sum_prod_cycleProduct` | one cycle of length ℓ; ι empty | product map `D^ℓ → D` is `|D|^(ℓ−1)`-to-one; `1 = |D|⁰ · 1` | true |
| `IsPlethysm`, `existsUnique_isPlethysm` (§4.3) | uniqueness; `P(f, 0)`; `P(p_n, 2 p_1)` | a ring map into torsion-free `Λ_ℤ` is fixed by its values on the `p_m`; `ε(f)`; `2 p_n` | the three laws determine plethysm; agrees with §4.3 |
| §6.3 Theorem A2.8; Lean `stableFrobeniusCharacteristic_indClassFunction_wreathClassFunction` | `k = m = 2`, four pairs of characters; `m = 1`; `m = 0` | `h_2[h_2] = s_4 + s_22`, `h_2[e_2] = s_22 + s_1111`, `e_2[h_2] = s_31`, `e_2[e_2] = s_211`, dimensions `1+2, 2+1, 3, 3`, each `24/8`; `p_1[G] = G`; `r = r` | true |
| Layer 6 Examples: the sum of the four | linear characters of the dihedral group of order 8 | `s_4 + s_31 + 2 s_22 + s_211 + s_1111`, dimension `1+3+4+3+1 = 12 = 24/2`; `(p_1⁴ + p_2²)/2` | true |
| §6.4 Schur positivity; Lean `schurBasis_repr_nonneg` | `p_2[s_1]`; `h_2[p_2]`; `e_2[1]`; `h_3[0]` | `s_2 − s_11`; `m_4 + m_22 = s_4 − s_31 + s_22`; 0; 0 | true; both hypotheses needed |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.6 | SchurWeyl §7.7 | yes, on `main` | yes | compares Δ with splitting the alphabet through `Fin d ⊕ Fin e ≃ Fin (d + e)` |
| §1.7 | SchurWeyl §7.5 | yes, on `main` | yes | the stable ring, ω and the specializations |
| §1.7 | SymmetricPolynomialsAndBinaryForms §1.1 | yes, on `main` | yes | generation and independence of `h_1, …, h_n`; direction of supply is R02 |
| §1.7 | SymmetricPolynomialsAndBinaryForms §1.2 | yes, on `main` | yes | presentation by power sums when `|σ|!` is a unit; R02 |
| §2.2 | SchurWeyl §7.1 | yes, on `main` | yes | bounded skew tableaux, the skew Schur polynomial as their weight sum, standard skew tableaux |
| §2.2 | SchurWeyl §7.2 | yes, on `main` | yes | `LRTableau` and `lrCoefficient μ ν κ = Nat.card (LRTableau μ κ ν)`, with the product rule |
| §2.2 | SchurWeyl §7.5 | yes, on `main` | yes | both Pieri rules in `Λ_R`, each recovered from the other under ω |
| §2.2 | SchurWeyl §7.7 | yes, on `main` | yes | Δ compared with splitting the alphabet through `Fin d ⊕ Fin e ≃ Fin (d + e)`; the added rim-hook sentence itself rests on the pinned `TauCeti.psum_mul_schurPoly` |
| §3.5 | PlanePartitions §1.1 | yes, in this pull request | yes | the carrier with size |
| §3.5 | PlanePartitions §1.3 | yes, in this pull request | yes | `IsInBox`, finiteness and the box model; its Lean instance is `sorry` (R01) |
| §3.6 | SchurWeyl §7.1 | yes, on `main` | yes | standard skew tableaux |
| §6.3 | SchurWeyl §7.6 | yes, on `main` | yes | `ch_n`, the cycle-type formula, the integral lattice |
| §6.4 | SchurWeyl §7.2 | yes, on `main` | yes | `lrCoefficient` is a cardinality, so natural |
| §6.4 | SchurWeyl §7.6 | yes, on `main` | yes | `ch(χ^λ) = s_λ` |
| §6.4 (remark) | ClassicalGroups §4.4 | yes, in this pull request | yes | a consumer of §4.4 here; named as a second proof, not in the *Needs:* line |

- Downstream use: Theorem A2.8, 6 clauses: `Sₖ ≀ Sₘ` → Tau Ceti `TauCeti.WreathProduct`; block embedding → `imprimitiveToPerm` with `finProdFinEquiv`; `σ ≀ τ` → `Representation.wreathTensor`, `Representation.tprod`; induction → `Subgroup.indClassFunction`; `ch` → `TauCeti.stableFrobeniusCharacteristic`; plethysm → §4.3 through `IsPlethysm`.
- Record of the roadmap on `main`: the five layers and all their headings are kept; one layer and fifteen headings are added; §3.5 keeps its id and subject.
- Library declarations at the pins: the Tau Ceti and Mathlib names of the added *Needs:* lines and contracts were looked up, none missing (opened, among them, `Representation.trace_wreathTensor`, `TauCeti.frobeniusCharacteristic_indClassFunction`, `TauCeti.psum_mul_schurPoly`, `TauCeti.WreathProduct.mem_range_imprimitiveToPerm_iff`). No pinned declaration states the cycle type of a block permutation, the normalizer identity, `ω_d`, the two-alphabet kernels or plethysm.
- Source locators: 0 read in Stanley's second volume (no legal copy); 17 of its numbers in the added sections agree with the labels or docstrings of the Axiom files the README points at (Prop. 7.5.3, 7.8.2, 7.8.3, 7.8.4, (7.28), (7.29), Thm 7.12.1, 7.14.3, Cor. 7.16.3, 7.21.4, 7.23.6, Prop. 7.19.2, Thm 7.24.4, Cor. 7.24.6, Thm A2.7, A2.8, p. 449); 18 of the 20 Axiom file paths fetched as written, the other two are N01.
- Elaboration of `Suggested.lean`: 29 `sorry` warnings and nothing else. `#check` of twelve added declarations against the README: every binder present (`[NeZero k]`, `[Finite ι]`, the finite-dimensionality instances, the orbit-quotient `Fintype`), nothing dropped. `#print axioms sum_planePartition_mul_prod` lists `sorryAx`, as any sorried theorem does; the sorried instance was read in the PlanePartitions file.
- One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy: none of the 29 sorried theorems closes.
- Dependency check: `depcheck: 24 roadmaps, 103 edges, 0 problem(s)`; no UPWARD or CYCLE line. It does not see the edge of R02, which was found by reading the two READMEs.
- Seeded sample: §§2.5, 3.6, 4.8, 6.1 and 6.3 lie in the change and are rows above; the other ten sampled targets lie in untouched text and were not read again. Previous review: no finding to follow up.

Overlap check: read PSHAlgebras (open; owns the character rings `R(G ≀ S_*)` and the classification of `Irr(G ≀ S_n)`, which this roadmap's scope leaves outside; it states neither the character of `σ ≀ τ` at an element, nor the embedding in `S_(km)`, nor plethysm), SchurWeyl (`main`, Layer 7), ClassicalGroups §4.4 and PlanePartitions (this pull request); plane partitions and the box model: owner PlanePartitions, cited; MacMahon's box formula: owner this roadmap, PlanePartitions says so; Schur positivity of plethysm: owner this roadmap; nothing has two owners.

Source independence: changed passages only: 5 passages compared with 1 source (the docstrings of the Axiom formalisation at the cited files, for §§2.5, 3.6 twice, 5.6 and 6.3), only formulas shared; largest share of the locators the change adds: Stanley, *Enumerative Combinatorics* 2, all of them; contents compared with it for the new Layer 6: not possible, the book could not be read.

Research link: Layer 6 states Theorems A2.7 and A2.8 of Stanley (1999, Appendix 2 to Chapter 7; README references), the character-theoretic form of plethysm of Macdonald (1995, I.8) and Loehr–Remmel (2011); ClassicalGroups §4.4 of this pull request uses plethysm for composites of polynomial representations. Rests on the README.

## Not verifiable

- Stanley, *Enumerative Combinatorics*, vol. 2: no legal copy. Every source locator of the added sections is into it; they were compared only with the labels in the Axiom formalisation. Propositions 7.4.3 and 7.7.4, Definition 7.24.1 and the equation numbers (7.4)–(7.21) of §1.6 have no such witness.
- The description's account of how the text was written and checked: statements about process.

Automatic checks set aside as false positives: none. The one check that failed, on the imports of the Lean file, is real and is R01.

## Source issues

- none

## For the human reviewers

- **Not tested.** Stanley, *Enumerative Combinatorics* 2 carries every source locator of the added sections; its text and contents page could not be read, so wording and the arrangement of the new Layer 6 were not compared with it.
- **Licence.** Layer 6 of `Suggested.lean` has names parallel to the Axiom formalisation (Apache-2.0, cited in the references), for example `sum_prod_cycleProduct` beside its `sum_prod_wreathCycleProduct` in `SymmetricGroupCharacter/WreathCycles.lean`; the statements are on different carriers.
- **Scope.** PSHAlgebras, an open pull request, plans the classification of the irreducible characters of wreath products; this roadmap's scope section leaves that outside without naming an owner.
