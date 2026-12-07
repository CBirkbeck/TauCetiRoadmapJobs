# Review of PSHAlgebras (pull request #4565 at 577d074)

**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired and the repairs introduce no false statement. §2.2 now takes the route the cited source gives (the PSH-isomorphism with `Λ_ℤ` first, then transport of Jacobi–Trudi, Pieri and `ω`), with the suppliers it needs listed and present on main, and `Suggested.lean` has no `set_option` and elaborates with `sorry` as its only warning. There is one small correction (two of the docstring's "not statable" reasons are not obstructions) and one format note, neither blocking; the two points for the human reviewers stand as before.

## C01 — Two of the module docstring's reasons for leaving a headline unstated are not obstructions

The docstring of `TauCetiRoadmap/PSHAlgebras/Suggested.lean` says the Jacobi–Trudi classification of §2.2(2) and polynomial generation of §2.1(4) "need a `CommRing` carrier … whereas `PSHAlgebra` is formulated over `[Semiring H]`", and that the antipode of §1.1(2) has "no separate `HopfAlgebra ℤ H` instance construction here". A reader takes these as carriers missing at the pins; they are not. On a copy of the file, a theorem with binders `{H Ω : Type*} [CommRing H] [Bialgebra ℤ H] (P : PSHAlgebra H Ω)`, the hypotheses of `card_layer_eq_card_partition` and a canonical pair `x y`, concluding `α ∈ P.layer n ↔ ∃ l : List ℕ, l.Pairwise (· ≥ ·) ∧ (∀ i ∈ l, 0 < i) ∧ l.sum = n ∧ P.basis α = Matrix.det (Matrix.of fun i j : Fin l.length => if (i : ℕ) ≤ l.get i + j then P.basis (x (l.get i + j - i)) else 0)`, elaborates with `sorry` only; so does `∃! h : HopfAlgebra ℤ H, h.toBialgebra = inst` for `[inst : Bialgebra ℤ H]`.

Either state the two (the determinantal classification is one of the Summary's Layer 2 headlines), or keep them out and give the actual reason: that the structure is deliberately over `[Semiring H]`, commutativity being the theorem `isMulCommutative`, so a determinantal statement would have to assume a second, commutative-ring structure on `H`. The choice is the author's.

## N01 — The first sentence of §2.2 answers a reader who is not there

"(using only Layer 1 and the `Λ_ℤ` suppliers below, with no cycle)" (line 182) is a remark about the plan's bookkeeping; "using only Layer 1 and the `Λ_ℤ` suppliers" says what an implementer needs.

## Previous findings

- R01 — repaired: §2.2 now reads "establish the PSH-isomorphism `H ≃ Λ_ℤ` sending `x_n ↦ h_n` and `y_n ↦ e_n`, and transport from `Λ_ℤ`", cites Theorem 3.3.3(f)–(g) with Theorem 2.4.6, and its *Needs* lists SchurWeyl §§7.2, 7.5, 7.7 and SymmetricFunctions §2.1.
- R02 — repaired: `Suggested.lean` has no `set_option`; it elaborates with eleven `sorry` warnings and nothing else.
- C01 — repaired: Conventions now say the roadmap "restricts to PSH-algebras of *finite type*", with the reason and the remark that a universal PSH-algebra is of finite type.
- C02 — repaired: both Summary sentences carry "dividing degrees by `deg ρ`".
- C03 — repaired: §3.3(3) is "Deduced in one line from the induced description in Grinberg–Reiner, Theorem 4.5.2"; Corollary 4.5.3 is no longer cited.
- C04 — repaired: §1.3(3) identifies `Ω(ρ)` with `Σ(ρ)` of Definition 3.2.1; §2.1(1) states the equivalence with Theorem 3.3.1(b).
- C05 — repaired: §3.2 constructs the block embedding into `TauCeti.WreathProduct G (Fin m ⊕ Fin n)` from `Equiv.Perm.sumCongr` and `Sum.elim`, then transports by `congr`.
- C06 — partly repaired: every unstated headline is now named in the docstring, but two of the reasons given are not obstructions (C01 above).
- N01 — repaired: Definition 3.0.1 (§1.1, §1.2(1)), Proposition 1.4.16 (§1.1(2)) and the proof of Proposition 3.2.7 with (3.3.1) (§1.2(4)) are cited.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Summary, uniqueness of the universal PSH "dividing degrees by `deg ρ`" | `Λ` regraded with `deg h_n = 2n` | no degree-1 element before; after dividing by 2 it is `Λ` | sound | none |
| Conventions, finite type | universal case; two degree-1 primitives | GR proof of 3.3.1 derives finite type from (3.3.1); `|Ω_2| = 5` finite | sound, restriction now stated | none |
| §1.2(1) primitive ⇔ `c(α, β, ρ) = 0` for `deg α, deg β > 0` | coefficients of `Δρ` at `(ρ, one)`, `(one, ρ)`, `(one, one)` | `1`, `1`, `0` (homogeneity, `deg ρ > 0`); `deg α = 0` forces `α = one` | sound | none |
| §1.3(3) `Ω(ρ) = Σ(ρ)` | two degree-1 primitives: `one`, `ρ₁ρ₂` | `one` in both sets; `ρ₂*(ρ₁ρ₂) = ρ₁ ≠ 0` and `⟨ρ₁ρ₂, ρ₁ⁿ⟩ = 0`: outside both | sound | none |
| §2.1(1) equivalence with GR 3.3.1(b) | `Λ`, `x_n = h_n`; general `n` | `e_2^⊥ h_n = 0`; `(ρ*)^{n−2} e_2^⊥ x_n = e_2^⊥ x_2 = ⟨y_2, x_2⟩ = 0`, and §1.2(4) iterated on a nonnegative element forces `e_2^⊥ x_n = 0` | sound | none |
| §2.2 `Λ_ℤ` is a universal PSH | `|λ| ≥ 2`; `λ = (1)` | coefficient of `s_{(1)} ⊗ s_ν` in `Δ s_λ` is `1` for `ν = λ − □`: not primitive; `Δ s_{(1)}` primitive | sound; positivity from SchurWeyl §7.2 (`lrCoefficient` is a cardinality) | none |
| §2.2 Jacobi–Trudi, Pieri, `ω` by transport | `λ = ∅`, `(1,1)`, `n = 3` | empty determinant `1 = one`; `x_1² − x_2 = y_2`; `ρ·s_{(2)} = s_{(3)} + s_{(2,1)}`, `⟨ρ³, ρ³⟩ = 6` | sound; route is GR proof of 3.3.3(g) | none |
| §2.3(1)–(2) rigidity, comparison | `id` vs `ω` on `Λ` | differ at `x_2 ≠ y_2`; existence by `H ≃ Λ ≃ H'` from §2.2 | sound | none |
| §3.2 block embedding | `((f, σ), (g, τ)) ↦ (Sum.elim f g, sumCongr σ τ)` | multiplicative for the action `(σ·f)(i) = f(σ⁻¹ i)`; injective; image of order `|G|^{m+n} m! n!` | sound | none |
| §3.3(3) degree formula from GR 4.5.2 | `B_2`: `((1),(1))`; `B_3`: `((2,1), ∅)`, `((2),(1))` | `2`; `2`; `3`; all ten degrees `1⁴, 2², 3⁴`, squares sum `48` | sound | none |
| Docstring "not statable" items | probe statements with `[CommRing H]`; `∃! h : HopfAlgebra ℤ H, …` | both elaborate, `sorry` only | reasons inaccurate | C01 |
| `isMulCommutative` (one-tactic probe) | `infer_instance`, `simp` | both fail | not padding | none |

The rows for untouched statements stand as in the previous review, of `c0a04c0`.

- Source locators checked against the text (Grinberg–Reiner, arXiv:1409.8356v7): 10 — Proposition 1.4.16, Definition 3.2.1, Proposition 3.2.7, Theorem 3.3.1 with properties (a)–(d), (3.3.1) and the finite-type remark after it, Theorem 3.3.3(e)–(g) and the proof of (g), Proposition 3.3.5 (as used for (f)), Theorem 2.4.6, Definition 4.5.1, Theorem 4.5.2.
- Library declarations opened at the pin: `Equiv.Perm.sumCongr` (`Mathlib/Logic/Equiv/Sum.lean`), `Equiv.Perm.sumCongrHom` (`Mathlib/Algebra/Group/End.lean`), `TauCeti.WreathProduct.congr`, `.emptyEquiv`, `.finOneEquiv`, `.card` (`TauCeti/GroupTheory/Perm/WreathProduct/Basic.lean`).
- Cross-roadmap citations resolved on main: RepresentationTheory/SchurWeyl §7.2 (`lrCoefficient` as a cardinality, `littlewoodRichardson`), §7.5 (stable `Λ_R`, Schur basis, dual Jacobi–Trudi, `ω(s_λ) = s_{λᵗ}`, Pieri under `ω`, Hall form), §7.7 (Hopf structure); SymmetricFunctions §2.1 (`⟨f g, h⟩ = ⟨f ⊗ g, Δ h⟩`). All state what is cited.
- Dependency check: `depcheck: 51 roadmaps, 228 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. Elaboration: `Suggested.lean` elaborates, eleven `sorry` warnings and nothing else; no statement changed in the diff, so the elaborated signatures are as compared in the previous review.
- Pull request text: title and description read against this head; the `set_option` sentence is gone, the supplier list names SchurWeyl §§7.2, 7.5–7.7 consumed in §§2.2–2.3, and the counts (9 definitions, 11 theorems) agree with the file. No file changed outside the folder.
- Overlap check: read SymmetricFunctions (main), RepresentationTheory/SchurWeyl (main); adjoint operators on `Λ` → SymmetricFunctions §2.1; `Λ_ℤ`, its Schur basis, Littlewood–Richardson, Jacobi–Trudi, `ω`, `ch` → SchurWeyl Layer 7 (consumed here in §§2.2–2.3, 3.1(3)); nothing else shared.

Source independence: changed passages only; 5 passages compared with 1 source (Grinberg–Reiner), none shared; largest share Grinberg–Reiner, all locator groups; the diff adds, removes or reorders no layer, so the contents comparison stands as in the previous review: independent. Macdonald and Zelevinsky were not read.

Research link: Zelevinsky's 1981 structure theory of PSH-algebras (LNM 869), as presented by Grinberg–Reiner (arXiv 2014, v7), which they apply to the characters of `S_n`, `Γ ≀ S_n` and `GL_n(𝔽_q)`; rests on the README's references and Grinberg–Reiner §§3–4.

## Not verifiable

- Macdonald, *Symmetric Functions and Hall Polynomials*, Chapter I, Appendix B: not readable from a legal place; cited in References only, no statement depends on it.
- Zelevinsky, LNM 869: not readable from a legal place; cited in References only.

## Source issues

- none

## For the human reviewers

- Scope: every locator in the README is to one text, Grinberg–Reiner's arXiv notes (arXiv:1409.8356v7); the two published references (Zelevinsky LNM 869, Macdonald) carry no locator and, by the description, were not read.
- Licence: the description says the name `mulAdjoint` follows `TauCeti.HallAlgebra.mulAdjoint` on Tau Ceti main (not at the pin) and mentions `leanprover-community/riemann-hypothesis` (`skew_mul`); I did not compare `TauCetiRoadmap/PSHAlgebras/Suggested.lean` with either.
