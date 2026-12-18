# Review of FullCentresAndModularInvariants (pull request #6689 at f9c28b1)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, since `fullCentre_exists` now carries the ground field, algebraic closure, characteristic zero, the linear structures and finite-dimensional Hom spaces in its own signature, and the file elaborates with `sorry` as its only warning. The four earlier small corrections are repaired, and the two papers now cited for the S-intertwining identity were read at their locators and say what the references claim. There are one small correction and two format notes, none blocking, and one point of policy is left for the human reviewers.

## C01 — The entry for [FFRS] calls the numbers of its §3.5 "full-centre coefficients", but there `Z(A)` is another object

An implementer who opens [FFRS] §3.5 for the full centre finds, at equation (3.9), an object of `C ⊠ C̄` defined as a direct sum `⨁ (U_i × U_j)^{Z̃(A)_ij}` with multiplicities `Z̃(A)_ij = dim Hom_A|A(U_i ⊗⁺ A ⊗⁻ U_j∨, A)`; it is not defined by the universal property of §0.1 and has no algebra structure at that point. Appendix A, (A.1)–(A.3), then shows that this object is isomorphic, as an object, to the left centre `C_l((A × 1) ⊗ T_C)`. Kong–Runkel make the same warning where they quote (A.3), in the proof of their Proposition 2.7. The entry would be right as: "§3.5 (symmetric special Frobenius conventions; the object `Z(A)` of (3.9), defined by its bimodule-Hom multiplicities), Appendix A, (A.1)–(A.3) (its identification, as an object, with the left centre)".

## N01 — Mathlib pull-request numbers in the references

[M1] and [M2] are still cited by pull-request link (carried from the previous review).

## N02 — The two new reference entries: author order and venue

The paper [FFRS] lists its authors as Runkel, Fjelstad, Fuchs, Schweigert (its title page); the entry puts Fjelstad first. Both new entries give only the arXiv link; the published versions are Contemp. Math. 431 (2007) 225–247 and Nucl. Phys. B 646 (2002) 353–497, as the bibliography of [KR] gives them.

## Previous findings

- R01 — repaired: `theorem fullCentre_exists {C : Type u} [Category.{v} C] [MonoidalCategory C] (k : Type w) [Field k] [IsAlgClosed k] [CharZero k] … [Linear k C] [MonoidalLinear k C] … [∀ X Y : C, FiniteDimensional k (X ⟶ Y)] …`; the elaborated type keeps every binder.
- C01 — repaired: the description now names `fullCentre_exists`, the bimodule signature, the suppliers and "the native acceptance declarations".
- C02 — repaired: §1.1 reads "For the bimodule form assume that coequalizers exist and tensoring on either side preserves them", and the convention on Morita equivalence says the same.
- C03 — repaired: the contract reads "§§2.1–2.2 supply the categorical S-matrix identities used by §2.2; the T-matrix convention is fixed in that roadmap's conventions"; §§3.1–3.2 are gone.
- C04 — repaired: "Proposition 2.7 quotes the S-intertwining identity rather than proving it: the coefficient comparison is [FFRS] Appendix A, equation (A.3), combined with [FRS1] equation (5.65) and Theorem 5.1"; both read (C01 on one phrase).
- N01 — repaired: the five names stand in §§0.1, 0.2 and 1.1; the Morita theorem is `nonempty_fullCentre_iso_of_morita`; the docstring title ends "target signatures".
- N02 — not repaired: the two pull-request links remain (N01 above).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.2 existence, Lean `fullCentre_exists` | elaborated type; Rep_ℝ(ℤ/3); Vec_{ℤ/p} in characteristic p; Vec_k with A = Mat₂(k) | type has `k`, `Field`, `IsAlgClosed`, `CharZero`, `Linear`, `MonoidalLinear`, `FiniteDimensional`; ℝ not algebraically closed, char p excluded; centre of Mat₂(k) is k | Lean equals README §0.2 | none |
| 1.1 Morita invariance, Lean `nonempty_fullCentre_iso_of_morita` | A = B with X = Y regular; Mat_n(ℂ) and ℂ in Vec_ℂ | two full centres of A: unique compatible iso by terminality; centres ℂ and ℂ, dims of algebras n² and 1 | holds; coequalizer hypotheses now in README | none |
| 2.2 S M_A = M_A S, via [KR] Prop. 2.7, [FFRS] (A.3), [FRS1] (5.65), Thm 5.1 | unit algebra in pointed ℤ/3, `S_ab = ω^{2ab}`, `θ = (1, ω, ω)` | [KR] Z = swap of labels 1, 2 = E; `S_{−a,b} = S_{a,−b}` so E S = S E; M = Z·E = identity; T E = E T since θ₁ = θ₂ | commutes on both sides | none |
| 2.2 M_A(0,0) = 1, [FRS1] Thm 5.1(iii) | unit algebra; Mat_n(ℂ) in Vec | Z₀₀ = dim of the centre of A_top: 1 and 1 | agrees with the README Check ([1], not [n²]) | none |
| [FFRS] normalisation (reference entry) | special Frobenius, §3.5 | m ∘ Δ = id_A and ε ∘ η = dim(A); for Mat_n in Vec: ε∘η = n² | as the entry says | none |
| [FFRS] `Z(A)` of §3.5 | unit algebra | (3.9): ⨁ (U_i × U_j)^{Z̃_ij}, an object defined by multiplicities, not the terminal object of §0.1 | wording of the entry | C01 |

The rows for the statements the change does not touch stand as in the previous review, of `ab9864c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | TensorMoritaAndCentres §3.1 | yes | yes | finite centres, forgetful functor |
| 0.2 | TensorMoritaAndCentres §3.1 | yes | yes | right adjoint, canonical central algebra |
| 0.2 | PivotalSpherical §§2.1, 3.1–3.4, 11.1 | yes | yes | traces, pairings, split simple families, induction functor over a field `k` (now matched by the Lean signature) |
| 1.1 | TensorMoritaAndCentres §§0.1–0.2 | yes | yes | `Bimod.tensorBimod` with its coequalizer and tensor-preservation hypotheses, which §1.1 now states |
| 1.1 | FiniteTensorAndExactModuleCategories §§1.1–1.2, 3.1 | yes | yes | actions, algebra modules, internal end |
| contract (for 2.2) | BraidedFusionAndModularData §§1.1, 2.1–2.2 and its conventions | yes | yes | S symmetry and duality in §1.1, `S² = dim(C) E` in §2.1; `T_ii = θ_i⁻¹` and `E` in the conventions |

- Source locators checked against the text: 7 ([KR] Proposition 2.7 and its proof; [FFRS] §3.5 with (3.9), Appendix A (A.1), (A.2), (A.3); [FRS1] §5.3 Theorem 5.1 with (5.31)–(5.33), §5.4 (5.64)–(5.65)). All say what the README says; C01 concerns one phrase.
- Cross-roadmap citations of the changed sections resolved on main: 6 rows above, all found. The two open roadmaps that consume this one (FiniteGroupCentralAlgebras, SU2ModuleCategoriesAndFullCentreRealization) cite section ids the change leaves in place.
- Elaboration: `Suggested.lean` elaborates with `sorry` as its only warning (two). The elaborated types of the five declarations were compared with the README: `fullCentre_exists` keeps all its binders; `nonempty_fullCentre_iso_of_morita` keeps the three colimit hypotheses; the three definitions mention only the monoidal category.
- Dependency check: `depcheck: 43 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Automatic checks: all passed at this head.
- Pull request's title and description read against the head: nothing contradicted, nothing left unstated.

Overlap check: read FiniteGroupCentralAlgebras, SU2ModuleCategoriesAndFullCentreRealization, FusionArithmeticAndLifting, ConcreteFusionCategories, TensorMoritaAndCentres, FusionExtensionsAndBrauerPicard; the full centre of an algebra is owned here alone (the first says so, the second consumes it, the others do not mention it); the canonical algebra is owned by PivotalSpherical §6.5 and `R(𝟙)` by TensorMoritaAndCentres §3.1, both cited.

Source independence: changed passages only; 5 passages compared with 3 sources ([KR], [FFRS], [FRS1]), none shared beyond formulas and standard names; largest share [KR], 7 of 22 locators; no layer added, removed or reordered, so the arrangement stands as compared in the previous review: independent. [EGNO] was not read.

Research link: Layer 2 is the theorem of Kong–Runkel (2008) that full centres separate Morita classes of simple non-degenerate algebras in a modular tensor category; Layers 0–1 are Davydov's universal full centre (2010); both serve the algebraic description of rational conformal field theory. Rests on the README references and [KR] §1.

Scope: mainstream mathematics — Kong–Runkel, Adv. Math. 219 (2008); Davydov, Adv. Math. 225 (2010) and J. Algebra 323 (2010) (Crossref, previous review); new sources Runkel–Fjelstad–Fuchs–Schweigert, Contemp. Math. 431 (2007), and Fuchs–Runkel–Schweigert, Nucl. Phys. B 646 (2002) (from the bibliography of [KR]). No cited author is the pull request's author.

## Not verifiable

- [EGNO] §§7.12–7.16, 8.13–8.17, 8.20–8.21: the book was not read (no open copy); no statement of the README rests on it alone.
- The contents of the Mathlib pull requests [M1] and [M2] were not read against their descriptions in the references.
- The results [FFRS] takes from other papers inside Appendix A (Propositions 3.6, 3.14(i) and Theorem 5.23(iii) of a paper of Fröhlich–Fuchs–Runkel–Schweigert, and a lemma of a later part of the TFT series) were not opened.

## Source issues

- none

## For the human reviewers

- The contract "From Mathlib and Tau Ceti" of the README takes interface shapes from two open, unmerged Mathlib pull requests ([M1], [M2]); whether a roadmap may follow unmerged designs is a matter of policy.
