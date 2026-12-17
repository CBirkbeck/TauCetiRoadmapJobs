# Review of AccessibleTensorTowersAndCompactReconstruction (pull request #6785 at 909aba8)

**Verdict:** needs changes

**Summary.** Needs changes, for two reasons, neither of which touches the mathematics of the accessible-tower argument: §7.3 obtains weak integrality from property F through Li–Ruan's theorem, which no target and no supplier section provides, and §§0.1–0.2 and 2.1 plan again objects that three supplier roadmaps already own (the tensor-power braid representation, the image algebras and the kernel/image form of a localization, positive-power generation, semisimplicity of `A_n`). The 15 sampled targets agree with Galindo–Rowell–Ruan at their theorem numbers, and the file elaborates. There are five small corrections and one format note, none blocking; the humans should note that the main source is a preprint dated two days before this review.

## R01 (P2) — §7.3 derives weak integrality from property F by a theorem that nothing in the plan supplies

An implementer of §7.3 reaches "verify Li–Ruan's positivity on every nonzero object of C′∩C_ad before deriving weak integrality" (line 487) and finds that the derivation itself, Li–Ruan's Theorem 1.1 (property F plus a pivotal structure positive on `C′∩C_ad` implies weak integrality), is only a bibliography entry: the `*Needs:*` line of §7.3 (lines 497–500) lists §6.4, WeaklyGroupTheoreticalBraidImages §§2.1–2.2, CategoricalOperatorAlgebras CA2a and CA2d, TensorMoritaAndCentres and PivotalSpherical, none of which states it. I searched the roadmaps on main and the open ones for the theorem: the only other mention is the reference list of BraidImageFiniteness, whose scope section says that the relation between property F and weak integrality is not assumed there.

The smallest repair uses the roadmap's own §7.4 and needs no new supplier: finite braid images are preserved by Galois conjugation, finite images are relatively compact, so property F for `C` gives the all-conjugates hypothesis of §7.4, which concludes weak integrality (this is the chain the source records after its Remark 8.11). State the invariance of finite images under `σ` as a step of §7.4, add §7.4 to the `*Needs:*` of §7.3, and drop the Li–Ruan step. Alternatively state Li–Ruan's Theorem 1.1 as a target of this roadmap with its hypotheses and a proof route.

## R02 (P2) — §§0.1, 0.2 and 2.1 construct again what BraidImageFiniteness, TensorEndomorphismLocalizations and GeometricBraidedFunctorsAndSemisimplicity own

Two roadmaps planning the same construction leave an implementer with two definitions of `A_n` and of a localization to reconcile. §0.1 says "Construct the braid representations on tensor powers and the unital complex image algebras A_n inside M_n" and "Give the localization/image-kernel equivalence and its Φ_n" (lines 83–88). BraidImageFiniteness §0.1 constructs `ρ_{X,n} : B_n → Aut(T_n(X))` with the Artin relations, the cases n = 0, 1 and reparenthesisation; TensorEndomorphismLocalizations §0.1 defines `A_n` as a subalgebra of `End(Xⁿ)`, defines localization by equal algebra kernels, and proves the equivalence with an injective map out of `A_n` and its juxtaposition compatibility, and its scope section claims "kernel/image APIs" while assigning the categorical braid representation to BraidImageFiniteness. Likewise §0.2's "prove positive-power generation" is TensorEndomorphismLocalizations §0.2 (each simple of ⟨X⟩ occurs in a positive power), and §2.1's "Prove A_n semisimple via a faithful direct sum of these modules" (line 152) is GeometricBraidedFunctorsAndSemisimplicity §4.1, which gives the faithful semisimple module for `A_n`, its matrix blocks and central idempotents.

Reword these as imports: take the representation from BraidImageFiniteness §0.1 (add it to the `*Needs:*` of §0.1), `A_n`, the localization and `Φ_n` from TensorEndomorphismLocalizations §0.1, positive-power generation from its §0.2, and semisimplicity of `A_n` from GeometricBraidedFunctorsAndSemisimplicity §4.1; keep as this roadmap's own targets only what those sections do not state (the degree-zero convention `A₀ = ℂ`, `Φ₀`, injectivity of `M_n ⊗ M_m → M_(n+m)`, the isotypic projectors `z_(V,S)` and `q_V`, the bounded return shifts, the growth limits and the Schur-commutant bound).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | TensorEndomorphismLocalizations §0.1 | yes, open new roadmap | yes | it already defines `A_n` and the localization (R02) |
| 0.1 | FiniteTensorAndExactModuleCategories §§0.1–0.2 | yes, main | yes | finite models, tensor and duality |
| 0.2 | TensorEndomorphismLocalizations §0.2 | yes | yes | trace uniqueness on the full tower; positive-power generation (R02) |
| 0.2 | FiniteTensorAndExactModuleCategories §0.5 | yes, main | yes | FP dimension character |
| 2.1 | GeometricBraidedFunctorsAndSemisimplicity §§0.1, 3.3, 4.1 | yes, open new roadmap | yes | §4.1 already gives semisimplicity of `A_n` (R02) |
| 2.1, 6.4 | InductionRestriction §5.4 | only in an open revision of InductionRestriction, which the description names | yes | finite-index ascent and normal restriction through its §5.2 |
| 2.1 | SchurWeyl §8.4 | yes, added by this pull request | yes | dimension `binomial(t+r²−1, r²−1)` and the bound on `max dim U_j` |
| 2.3 | TensorGroupActionsAndEquivariantization §§1.1, 2.1–2.2, 3.2 | yes, main | yes | de-equivariantization of a braided category, `FPdim(D_G) = FPdim(D)/|G|` |
| 2.3, 3.2, 5.1, 5.3 | TannakianCategories §§1.2, 2.2, 4.4 | yes, main | yes | super fibre functors, Schur functors, reconstruction of points |
| 2.3 | BraidedFusionAndModularData §1.2 | yes, main | partly | states the transparent centre and the Vec criterion; used here only for the notion |
| 2.3 | FiniteTensorAndExactModuleCategories §0.5 | yes, main | yes | |
| 4.1, 4.2 | UniversalAbelianTensorFactorizations §§0.1–0.2, 1.1–1.2, 2.1–2.2, 3.1–3.3 | yes, open new roadmap | yes | Serre-kernel factorization, multilinear lifting, grading, idempotents, generation |
| 5.1 | FiniteTensorAndExactModuleCategories §3.1 | yes, main | yes | internal Hom |
| 5.2 | TensorMoritaAndCentres §0.1 | yes, main | yes | relative algebra tensor product |
| 5.3 | OcneanuRigidity §9.2 | yes, added by this pull request | yes | finiteness of tensor-autoequivalence classes; Davydov–Yetter vanishing with coefficient `f` |
| 5.3, 6.3 | TensorGroupActionsAndEquivariantization §§0.1, 1.1, 2.2 | yes, main | yes | |
| 5.4, 7.1 | BasedRingsAndFusionGradings §§3.1–3.3 | yes, open new roadmap | yes | weak integrality and square classes (§3.3) |
| 6.1, 6.2, 6.4, 7.3 | CategoricalOperatorAlgebras CA1a, CA2a | yes, main | yes | C*-category and unitary-duality interfaces |
| 6.3, 6.4, 7.2, 7.3 | CategoricalOperatorAlgebras CA2c, CA2d | yes, added by this pull request | yes | Doplicher–Roberts reconstruction and crossed product; unitary modules, Morita transport, unitary equivariantization |
| 7.1, 7.2 | TensorEndomorphismLocalizations §§3.1, 4.1 | yes | yes | the sufficient localization and its unitary form |
| 7.3 | WeaklyGroupTheoreticalBraidImages §§2.1–2.2 | yes, open new roadmap | yes | property F for weakly group-theoretical braided categories |
| 7.3 | TensorMoritaAndCentres §§1.1, 2.2, 3.1 | yes, main | yes | dual category, Morita witnesses, centre through `C ⊠ C^rev` |
| 7.3 | PivotalSpherical §§6.2, 10.1 | yes, main | §6.2 yes; §10.1 not visibly | see C04 |
| 7.4 | PivotalSpherical §§6.1–6.2 | yes, main | yes for the global dimension | pseudo-unitarity is its §6.3 (C04) |

## C01 — The source is cited by TeX labels, which a reader of the arXiv PDF cannot find

The reference list gives Galindo–Rowell–Ruan as `prop:tower`, `thm:accessible-center`, `prop:general-rigidity` and thirteen more labels (lines 543–548), and no target carries a locator at its claim. The labels do not appear in the PDF. The numbers of version 2, which I read against each section, are: §1.1 Definition 4.1 and Proposition 4.2; §1.2 Proposition 4.3; §2.1 Lemma 4.4 and Proposition 4.5; §2.2 Lemmas 4.6–4.8, Theorem 4.10 and Theorem 1.4; §2.3 Proposition 2.2; §3.1 Theorem 1.3 and §5.1; §3.2 Lemma 5.1; §3.3 Lemma 5.3; §4.1 Proposition 5.5; §4.2 Proposition 5.6; §4.3 Proposition 5.8; §5.1 Lemma 6.3; §5.2 Lemma 6.1; §5.3 Lemma 6.4 and Proposition 6.5; §5.4 Proposition 7.1 and Lemma 2.4; §0.2 Lemma 2.5; §6.1 Proposition 8.3; §6.2 Lemma 8.4 and Proposition 8.5; §6.3 Lemma 8.6 and Theorem 8.1; §6.4 Lemma 8.2 and Corollary 8.10; §7.1 Theorems 1.1 and 1.2; §7.2 Corollary 8.7; §7.3 Corollaries 8.8 and 8.9; §7.4 Remark 8.11. Putting each in parentheses at its section would make every target checkable.

## C02 — The two Lean statements are auxiliary matrix facts, and the docstring does not say which headline theorems cannot be stated

`Suggested.lean` states that a partial trace of a Kronecker product recovers the first factor and that a nonzero idempotent complex matrix has positive natural-number trace. Neither names an object of the roadmap; the second is Mathlib's `LinearMap.IsProj.trace` with `LinearMap.IsIdempotentElem.trace_eq_zero_iff` (both in `Mathlib/LinearAlgebra/Trace.lean`) transported along `Matrix.toLin'`, and the first follows from unfolding the Kronecker product and one division. They ask an implementer for little. If they are kept, mark them as sanity checks of §1.2; they would also sit well as Checks in the README.

The headline theorems (§7.1, §6.4, §7.2) are not statable at the pins: Tau Ceti has `TauCeti.tensorPow` and `BraidGroup`, but no braid-group representation on tensor powers in a braided category, no image algebra `A_n` and no unitary fusion category. The module docstring should say this for each headline and name the missing carrier, in place of "not an exhaustive checklist".

## C03 — In §4.3 the object `B` is written with `Y`, which lives in `M`, not in `D`

"Construct B=S*⊗Y^(k−1) in degree −1" (line 288) places an object of the ambient category in the graded category `D`. The object meant is `S* ⊗ L^(k−1)` with `L` the degree-one generator of §4.1 (degree `−k + (k−1) = −1`), realized as `S* ⊗ Y^(k−1)`. The letter `B` is also the finite core of §5.3 and the braid group, and `T` is both the transparent retract of §3.2 and the transparent subcategory of §5.1; a second letter for one of each pair would help.

## C04 — Two PivotalSpherical citations point beside the section that is used

§7.4 passes from "unitarizable" to "pseudo-unitary" and cites PivotalSpherical §§6.1–6.2; pseudo-unitarity without a pivotal structure, and the unique positive pivotal structure of a pseudo-unitary category, are its §6.3 ("Pseudo-unitarity without a pivotal structure"). §7.3 needs the same §6.3 for "the canonical positive pivotal structure", and cites §10.1 (spherical implies ribbon), which no sentence of §7.3 uses. Cite §6.3 in both and say what §10.1 is for, or drop it.

## C05 — SchurWeyl §8.4 is added by two open pull requests

This pull request and the open batch revision that also changes SchurWeyl each add a section 8.4 there. The second to merge renumbers its addition and its citations (here: lines 48, 72 and 165).

## N01 — The README carries process text

The table of "Supplier publication status" with six pull-request links, "in the same PR" (lines 51, 72), "This specification was checked against roadmap main 15084650…", "still require mathematical review", and in the Lean docstring "not completed proofs or verified elaborations", describe the state of the work on one day. Cite suppliers by roadmap and section only and drop the dated sentences.

## Questions for the author

- §6.1 extends the adjoint "to accessible H_n", and §6.2 then repeats the transparent-denominator construction of §3.2 with orthogonal projections. The source instead changes the generator to the sum of all simples, adjoins the projections onto the simple summands to the braid algebras before passing to accessible endomorphisms, and inverts a rank-one projection (its §8.2, Lemma 8.4 and Proposition 8.5), which is how it separates `1` from the fermion. Is `H_n` in §6.1 meant to be `E_n` of the original generator, and has the route through the denominators of §3.2 been checked in the sVec case? I could not verify that route against a written proof.
- §7.3 applies the finite-image theorem to the Drinfeld centre of a weakly group-theoretical fusion category. Which cited section gives that this centre is weakly group-theoretical in the non-integral case? WeaklyGroupTheoreticalBraidImages §2.1 proves it for integral categories; I did not find the general statement.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.1 image algebras, juxtaposition | n = 0, 1; reducible Y | `A₀ = A₁ = ℂ` (image of `ℂ[B₁]`); source Definition 2.1 includes `Φ₀ = id` | agrees | R02 (ownership) |
| 1.2 partial-trace extension | e = 1 in degree 0; two auxiliaries e, f | `Θ_n = Φ_n` on `A_n`; `Φ(f⊗x)⊗P_e = P_f⊗Φ(x⊗e)`; `Tr P_e = rank > 0` | agrees with Proposition 4.3 | none |
| 2.1 growth | d = 1; r = 1; r = 2, t = 2 | d = 1: `b_n = 1`, bound `1/1`; r = 2, t = 2: `binomial(5,3) = 10 = 3² + 1²`; `r^t ≤ P_r(t)·max dim U_j` | agrees with Proposition 4.5 | R02 (semisimplicity) |
| 2.2 common idempotent | S transparent; no nontransparent S; d = 1 | `K_m(S) = S⊗Y^m`; m = 1, e = 1; bound `(d − d⁻¹)^m = 0` | agrees with Lemmas 4.7–4.8, Theorem 4.10 | none |
| 3.3 rectangular words | degree of `C_t(v)` | `h + rk(a−1) + ka(t−r) = ℓ + kat` with `ℓ = h − kr` | agrees with §5.3, Lemma 5.3 | none |
| 4.1 Serre factorization | grading | no maps between degrees; `D = ⊕ D_ℓ`, finite support | agrees with Proposition 5.5 | none |
| 4.2 rational rank | D = 1; D = L; stage t → t+1 | `ν(1) = 1`; `ν(L) = w⁻¹·w = 1`; dim multiplies by `w_T`, cancelled by `w_T^(−t)` | agrees with Proposition 5.6 | none |
| 5.2 balanced Z | block `M_i = ℂ^r`; simple Y | `e^a ⊗ e_b = δ_ab e^1 ⊗ e_1`: one copy; simple Y: `A = 1`, `Z = L*⊗L` | agrees with Lemma 6.1 | none |
| 5.3 finite Γ, embedding | character isomorphic to identity | `η_{F(Z)} π₀ = π₀(g*⁻¹⊗g) = π₀`, so `η = 1` on words | agrees with Lemma 6.4, Proposition 6.5 | none |
| 5.4 trace equality | idempotent onto `1 ≺ Z` | `1/ν(Z) = 1/FPdim F(Z)`; `Σ FPdim(T_i)² ∈ ℚ`; `FPdim C = |J|·FPdim M` | agrees with Proposition 7.1, Lemma 2.4 | none |
| 6.1 adjoints | e = 1; support projection p of `ee†` | recovers original adjoint; `ep = p`; `x ↦ x⊗p` injective *-map | agrees with Proposition 8.3 | question 1 |
| 6.4 compact images | finite image; `Hom(1,Xⁿ) = 0` | finite ⊂ compact; condition empty in that degree; Haar average is invariant, positive | agrees with Corollary 8.10, Lemma 8.2 | none |
| 7.1 necessity, simple equivalence | X = 1; Ising simple | X = 1: `(ℂ, 1)`, `FPdim² = 1`; Ising: `FPdim² = 2 ∈ ℤ`, supplier gives w = 2 | agrees with Theorems 1.1, 1.2 | none |
| 7.3 property F | hypothesis of Li–Ruan Theorem 1.1 | pivotal `j` positive on `C′∩C_ad` as README says; theorem itself unsupplied | statement agrees with Corollaries 8.8–8.9 | R01 |
| 7.4 Galois-compact | σ = id; general σ | `dim C = FPdim C`; `σ(FPdim C) = dim C^σ = FPdim C`, so rational algebraic integer | agrees with Remark 8.11 | used in R01's repair |
| Checks: `q_k ∉ A_k` | Y = 1 ⊕ U, k = 1, 2 | every element of `A_k` acts by `Σ a_β` on both inclusions; `q_k` by 0 and 1 | true | none |
| `partial_trace_recovers_factor` | simp probe | reduces to `(U i k · Σ P j j)/tr P = U i k`; closes after one division | true, not one tactic | C02 |
| `nonzero_idempotent_trace` | simp probe; Mathlib lemmas | simp makes no progress; `IsProj.trace` gives `tr = finrank(range)` | true, library near-match | C02 |

- Source locators checked against the text: 26 theorem-level locators of Galindo–Rowell–Ruan v2 (the list in C01), and the statement of Li–Ruan Theorem 1.1.
- Library declarations opened at the pin: `LinearMap.IsProj.trace`, `LinearMap.IsIdempotentElem.trace_eq_zero_iff` (`Mathlib/LinearAlgebra/Trace.lean`), `Matrix.trace_kronecker` (`Mathlib/LinearAlgebra/Matrix/Kronecker.lean`), `TauCeti.tensorPow` (`TauCeti/CategoryTheory/Monoidal/TensorPow/Basic.lean`).
- Cross-roadmap citations resolved: 15 roadmaps, the rows of the table under R02; 6 at open heads, 3 added by this pull request, the rest on main.
- Dependency check: `depcheck: 39 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with two `sorry` warnings and nothing else; the elaborated types of both declarations were compared with §1.2 and carry every binder (no section variables in the file).
- Description against the head: 25 targets, 15 suppliers and 16 labels counted and confirmed; the Mathlib revision it names is the pinned one.
- Downstream use: necessity (source Theorem 1.2), 5 clauses: nonzero X in a complex braided fusion category → conventions; localization (W, R) with equal algebra kernels → TensorEndomorphismLocalizations §0.1; `⟨X⟩` → its §0.2; weakly integral → BasedRingsAndFusionGradings §3.3; proof → §§1.2–5.4.
- Downstream use: compact-image criterion (source Corollary 8.10), 4 clauses: tensor generator X ≠ 0 → conventions; unitarizable → CategoricalOperatorAlgebras CA2a; relatively compact image in `End(Xⁿ)^×` → §6.4 with BraidImageFiniteness §0.1 for the image (R02); pure-braid image on `Hom(1, Xⁿ)` → §6.4.

Overlap check: read TensorEndomorphismLocalizations, WeaklyGroupTheoreticalBraidImages, BraidImageFiniteness, TensorGroupActionsAndEquivariantization, BraidedFusionAndModularData; the tensor-power braid representation is owned by BraidImageFiniteness, `A_n` and the kernel/image form of a localization by TensorEndomorphismLocalizations (R02); FusionArithmeticAndLifting, BraidedFusionWittAndCores and ConcreteFusionCategories were not read beyond a search for the objects of this roadmap, which found nothing shared.

Source independence: 12 passages compared with 1 source (Galindo–Rowell–Ruan v2), none shared beyond six consecutive words; largest share Galindo–Rowell–Ruan, 16 of 36 locators; contents compared with its sections 2–8: the layers follow the one proof in the order its dependencies force (§1.2 needs §1.1, §2.2 needs §§1.1 and 2.1, §3.1 needs §2.2, Layer 4 needs §3.3, Layer 5 needs §4.3, §5.4 needs §§4.2 and 5.3), with two layers to each of its sections 4 and 5, sections 6 and 7 merged, and the endpoints gathered in Layer 7: not one to one.

Research link: The headline targets are Theorems 1.1, 1.2 and 8.1 and Corollaries 8.7–8.10 of Galindo–Rowell–Ruan (2026), settling the Rowell–Wang localization conjecture and removing the pivotal hypothesis of Li–Ruan (2026); rests on the source read here and the README's references.

## Not verifiable

- The correctness of the proofs in Galindo–Rowell–Ruan beyond agreement of statements: a 42-page preprint, read at each locator, not refereed here.
- Li–Ruan beyond the statement of Theorem 1.1: 39 of its 61 pages were read only through character recognition.
- The locators of Godfard, Rowell–Wang, Terenzi, Deligne, ENO, EGNO, Doplicher–Roberts, Müger, Galindo, Carpi–Gaudio–Giorgetti–Hillier, Galindo–Hong–Rowell and Green–Nikshych in the reference list: outside the sample, not opened.
- Ownership against packages on the board: none are listed for this subject.

## Source issues

- **Misprint** in Galindo–Rowell–Ruan (arXiv:2611.27972v2) at Remark 8.11, condition (20), p. 39: the source says the braid images of every conjugate are compact; it should be relatively compact, as in Corollary 8.10 and the sentence before the remark; affects nothing.

## For the human reviewers

- Scope: the main source, arXiv:2611.27972v2, is dated 15 December 2026 and unrefereed; 16 of the README's 36 locators point to it, and Li–Ruan (arXiv:2611.06505, 4 November 2026) is also a preprint. Six suppliers are open pull requests by the same author.
- Licence: none.
