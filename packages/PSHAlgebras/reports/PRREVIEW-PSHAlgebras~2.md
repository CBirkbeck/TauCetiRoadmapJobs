# Review of PSHAlgebras (pull request #4565 at c0a04c0)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons. The classification of §2.2 (Pieri rule, `Ω_n = {s_λ}` by Jacobi–Trudi determinants, `ω(s_λ) = s_{λ'}`) is not stated or proved at the locators given, and the only cited proof passes through the comparison with `Λ_ℤ`, which the section's *Needs* line does not list; and `Suggested.lean` carries a `set_option`. Every statement I recomputed is true, and the file elaborates with `sorry` as its only warning. There are six small corrections and one format note, none blocking, and two points for the human reviewers (a single source carries every locator; a naming convention taken from outside formalisations).

## R01 (P2) — §2.2 is not what Theorem 3.3.3 and Lemma 3.3.4 of Grinberg–Reiner state, and the route they give needs `Λ_ℤ`, which the Needs line omits

An implementer who takes §2.2 with its *Needs* line (`§2.1`, `Nat.Partition`, `Matrix.det`, conjugate partitions; line 180) and opens the cited results finds no proof to follow. Theorem 3.3.3 has three parts: (e) the alternating relation and `A = ℤ[h_1, h_2, …] = ℤ[e_1, e_2, …]`, (f) the automorphism `ω`, (g) the two PSH-isomorphisms `A → Λ`. Lemma 3.3.4 is the unitriangularity `e_μ^⊥ h_λ ∈ {1, 0}`. None of them states the Pieri rule for `ρ`, the identity `Ω_n = {det(x_{λ_i − i + j})}`, or `ω(s_λ) = s_{λ'}`; the source says at Theorem 2.4.6 that it does not use the Jacobi–Trudi formulas afterwards. In the source these three items are obtained only by transport along (g): the isomorphism sends `Σ` to the Schur functions (end of the proof of Theorem 3.3.3, Grinberg–Reiner line 6496 of its text), and then Jacobi–Trudi (Theorem 2.4.6, (2.4.16)–(2.4.17)) and the Pieri rule hold in `Λ`. That proof of (g) uses that `Λ_ℤ` with its Schur basis is a PSH, i.e. the content of §2.3(2), including the nonnegativity of the Littlewood–Richardson coefficients (Corollary 2.6.12 there; `RepresentationTheory/SchurWeyl` §7.2 here), which the *Needs* of §2.3(2) (line 200: SchurWeyl §§7.5, 7.7, SymmetricFunctions §2.1) does not list either. So the README's order (§2.2 from §2.1 alone, then the comparison) and its sentence "Layer 2 proves the rigidity and classification of the universal PSH-algebra in purely abstract terms" (lines 37–38) are not supported by any locator given.

Smallest change, either of two. (a) Keep the cited route: in §2.2 cite Theorem 3.3.3(g) together with Theorem 2.4.6 and the Pieri rule of `Λ`; add to its *Needs* the first sentence of §2.3(2) and `RepresentationTheory/SchurWeyl` §7.5 (both Jacobi–Trudi identities, Pieri, `ω(s_λ) = s_{λᵗ}`); add `RepresentationTheory/SchurWeyl` §7.2 (or §7.6 with §3.1) to the *Needs* of §2.3(2) for positivity; and reword lines 37–38. No cycle arises: "`Λ_ℤ` is a universal PSH-algebra" needs only Layer 1 and the suppliers. (b) Keep the intrinsic order: give a locator in a source that proves the determinantal classification inside an abstract PSH-algebra (the description says Zelevinsky's monograph was not read), or write the route (the derivations `x_k*` acting on the determinant, then norm one and positivity).

## R02 (P2) — `Suggested.lean` contains `set_option autoImplicit false`

Line 4 of `TauCetiRoadmap/PSHAlgebras/Suggested.lean` is a `set_option`; the acceptance file may carry none of any kind. It is not needed: a copy of the file with that line deleted elaborates from the repository root with the same eleven `sorry` warnings and nothing else. Delete the line. The description's sentence "`Suggested.lean` elaborates with `set_option autoImplicit false`" goes with it.

## C01 — The definition adds finite type, which Grinberg–Reiner's PSH does not assume

Conventions (lines 48–50) and the structure field `layer : ℕ → Finset Ω` require finite homogeneous layers. Definition 3.0.1 of the source has no such condition, Theorem 3.2.3 is stated for every PSH with `𝒞` possibly infinite, and footnote 204 says how Proposition 2.8.2(iv) is used when the algebra is not of finite type. The README does not say that it restricts. Either say so in Conventions, with the reason (the adjoint `x*` is defined in Lean by a finite sum over the layers of degree `≤ deg γ`; §1.3(2)'s degree-layer count and §2.3(3) need finite layers), or keep finiteness as a hypothesis of the counting statements only. A universal PSH-algebra is automatically of finite type (proof of Theorem 3.3.1), so Layer 2 loses nothing either way.

## C02 — The Summary states the comparison with `Λ_ℤ` without the regrading

Lines 19–22 say every universal PSH-algebra "is isomorphic as a PSH-algebra to `Λ_ℤ`", and lines 10–12 that there is "a unique universal PSH-algebra". With the degree-preserving isomorphisms of §2.3(1) this holds only when `deg ρ = 1`: `Λ_ℤ` regraded by `deg h_n = 2n` is universal and has no element of degree 1. Layer 2 and line 63 do carry the normalisation; add "after dividing degrees by `deg ρ`" to the two Summary sentences.

## C03 — The degree formula of §3.3(3) has no locator that states it

§3.3 cites Definition 4.5.1, Theorem 4.5.2 and Corollary 4.5.3. Corollary 4.5.3 is the branching rule for restriction to `S_{n−1}[Γ] × Γ`, which the README does not state; the degree formula appears in none of the three. It does follow in one line from the induced description in Theorem 4.5.2 (index `n!/∏|λ(ρ)|!` times `∏ f^{λ(ρ)} (dim ρ)^{|λ(ρ)|}`; I checked it on `B_2` and `B_3`). Say that it is deduced from Theorem 4.5.2, and drop Corollary 4.5.3 or state the branching rule it is cited for.

## C04 — `Ω(ρ)` in §1.3 and the canonical sequences in §2.1 are characterised differently from the cited results

§1.3 defines `Ω(ρ)` by the vanishing of `(ρ')* α` for `ρ' ≠ ρ`; Definition 3.2.1 defines `Σ(ρ)` as the constituents of the powers `ρⁿ`, and Theorem 3.2.3 and Propositions 3.2.7–3.2.8 are about that set. §2.1(1) characterises `x_n, y_n` by `ρ* x_n = x_{n−1}` and `x_n ≠ y_n`; Theorem 3.3.1(b) characterises them by `e_2^⊥ h_n = 0 = h_2^⊥ e_n`. Both pairs agree, so no statement is affected: with the `ℕ^𝒞`-grading of Proposition 3.2.7, `(ρ')* σ = 0` exactly when the multidegree of `σ` vanishes at `ρ'`; and if `x_2 = h_2` and `ρ* x_n = x_{n−1}`, then `(ρ*)^{n−2} e_2^⊥ x_n = e_2^⊥ x_2 = 0`, which forces `e_2^⊥ x_n = 0` by (3.3.1). Since the cited theorems do not state the README's forms, add each equivalence as an item (one sentence each), so that the locators support what is written.

## C05 — The block embedding `G_m × G_n ↪ G_{m+n}` of §3.2 is not supplied by `WreathProduct.congr`

Line 261 embeds "via `WreathProduct.congr` along `Fin m ⊕ Fin n ≃ Fin (m + n)`". At the pin, `TauCeti.WreathProduct.congr` (in `TauCeti/GroupTheory/Perm/WreathProduct/Basic.lean`) is the isomorphism `WreathProduct D ι ≃* WreathProduct D κ` for `e : ι ≃ κ`; the file has no map from `WreathProduct D ι × WreathProduct D κ` to `WreathProduct D (ι ⊕ κ)`. Say that this homomorphism is constructed here (from `Equiv.Perm.sumCongr` and the sum of the two function factors) and then transported by `congr`.

## C06 — The module docstring does not name every headline that is not stated

The docstring lists four items as not statable. The Summary's Layer 2 headlines "basis elements are the Jacobi–Trudi determinants" (§2.2(2)) and `H = ℤ[x_1, x_2, …]` (§2.1(4)), the antipode of §1.1(2), and the degree formula of §3.3(3) are neither stated nor named there; `card_layer_eq_card_partition` is the count that follows from §2.2(2), not that item. Add them to the docstring with what each lacks (a commutative-ring carrier for `Matrix.det` and `MvPolynomial` when `H` is a bare `Semiring`; the character-ring carrier for §3.3(3)), or state them.

## N01 — Four statements carry no locator

The PSH axioms (Definition 3.0.1), the antipode of §1.1(2) (Proposition 1.4.16), and §1.2(1) and (4) (the latter is the exhaustion step in the proof of Proposition 3.2.7, and (3.3.1) in the universal case) are stated without one.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions / `PSHAlgebra` (GR Def. 3.0.1) | `H = ℤ`, `Ω = {one}`; zero ring; counit on degree `> 0` | Trivial PSH allowed, `𝒞 = ∅`; zero ring excluded (`one : Ω` forces a nonempty basis); `ε(γ) = 0` forced by counitality at coefficient of `one` | sound; finite type added | C01 |
| `mulAdjoint` definition | adjointness on basis; range of sum | `⟨xβ, γ⟩ ≠ 0 ⇒ deg β ≤ deg γ`, so the finite sum over layers `≤ deg γ` is the full adjoint; matches GR 2.8.2(i) (left multiplication) | sound | none |
| 1.1 commutativity, cocommutativity (GR 3.1.2, 3.1.4) | `H = ℤ`; `Λ` degree 2 | `𝒫 ∩ I² = 0` by positive definiteness; `(𝒫 ⊕ I²)_2` has index 2 in `Λ_2`, so only the intersection is used, as written | sound | N01 for antipode |
| 1.2(2) derivation (GR 2.8.2(iv)) | `ρ*(ρ²)` | `(ρ*ρ)ρ + ρ(ρ*ρ) = 2ρ`; no commutativity needed | sound | none |
| 1.2(3) Heisenberg | `ρ = ρ'`, `ρ ≠ ρ'`, `x = 1` | `ρ*ρ' = ⟨ρ, ρ'⟩·1 = δ`; `ρ*(ρ·1) = 1`, `ρ*(ρ'·1) = 0` | sound | none |
| 1.2(4) | primitive `α`; non-primitive `α` | `α*α = 1`; else `α ≤ τω ≤ ρ·m`, so `⟨ρ*α, m⟩ > 0`; no cancellation for nonnegative combinations | sound | N01 |
| 1.3 decomposition, degree-layer form (GR 3.2.3, 3.2.7–3.2.8) | `n = 0`; `H = ℤ`, `n > 0`; two degree-1 primitives, `n = 2` | `1 = 1`; `0 = 0`; `|Ω_2| = 2 + 2 + 1 = 5` on both sides | sound | C04 |
| 1.3 Checks | `⟨ρ₁ρ₂, ρ₁ρ₂⟩`, `⟨ρ², ρ²⟩` | `1`; `2` | true | none |
| 2.1(1) canonical sequences (GR 3.3.1, 3.3.3(e)) | `Λ`: basis elements with `ρ* s_λ` a single basis element | rectangles only; a chain of rectangles is `(n)` or `(1ⁿ)` throughout; `x_n ≠ y_n` leaves `(h, e)` and `(e, h)` | sound, two solutions | C04 |
| 2.1(2)–(4) | `n = 2, 3` alternating sum | `x_2 − (x_2 + y_2) + y_2 = 0`; degree 3 sum `0` | sound | none |
| 2.2 Pieri, `Ω_n = {s_λ}`, `ω` | `n = 3` | `ρ³ = s_3 + 2 s_21 + s_111`, norm `6 = 3!`; `det(e)` gives `s_{λ'}` | true; locator and Needs do not support it | R01 |
| 2.3(1) rigidity (GR 3.3.3(f)–(g), 3.3.5) | `id` vs `ω` | differ on `x_2 ≠ y_2`; exactly two | sound; Lean compares `basisEquiv` | none |
| 2.3(2) comparison | regraded `Λ` (`deg h_n = 2n`) | universal, no degree-1 element, so normalisation is needed | sound in Layer 2; Summary omits it; positivity supplier unlisted | C02, R01 |
| 2.3(3) layer cardinality | `C₂`-wreath algebra, `n = 2`; `n = 0`; `𝒞 = ∅` | `5 = 5`; `1 = 1`; `0 = 0` for `n > 0` | sound | none |
| 3.1 `R(S_*)` (GR 4.3.7, 4.3.10, 4.4.1) | `S_3` Check | `Ind = triv + std`, `3 = 3`; `Res std = triv⊠triv + sgn⊠triv` | sound | none |
| 3.2 wreath PSH (GR 4.3.7(b), 4.3.10, §4.5) | `congr` at the pin | only `ι ≃ κ ⇒ ≃*`; no product embedding | sound; embedding to be built | C05 |
| 3.3(2) class count / `card_conjClasses_wreathProduct` (GR 4.5.2) | `G = 1`; `n = 0`; `G = C₂`, `n = 2, 3` | `p(n)` both sides; `1 = 1`; `5 = 5`; `10 = 10` | sound | none |
| 3.3(3) degree formula | `B_2`, `B_3` | degrees `1,1,2,1,1` (squares sum 8); `1⁴, 2², 3⁴` (sum 48) | true; not at Cor. 4.5.3 | C03 |
| `set_option` in the Lean file | copy without line 4 | elaborates, 11 `sorry` warnings only | not needed | R02 |

- Source locators checked against the text: 16 in Grinberg–Reiner arXiv:1409.8356v7 (Def. 3.0.1, 3.1.1; Prop. 2.8.2, 3.1.2, 3.2.7, 3.2.8, 3.3.5, 4.3.7; Lemma 3.1.4, 3.3.4; Thm 3.2.3, 3.3.1, 3.3.3, 4.4.1, 4.5.2; Cor. 4.3.10, 4.5.3).
- Library declarations opened at the pin (Tau Ceti 2fd255d): `TauCeti.WreathProduct`, `.card`, `.emptyEquiv`, `.finOneEquiv`, `.congr`; `Equiv.Perm.finSumPermHom`; `Representation.wreathTensor`; `TauCeti.virtualCharacters`; `TauCeti.ClassFunction.exists_basis_ofCharacter`, `.exists_nonempty_equiv`, `.comap`; `Subgroup.indClassFun`, `Subgroup.resFDRep`; hook-length formula; Mathlib `IsMulCommutative`, `Coalgebra.IsCocomm`, `Module.Basis.tensorProduct`, `RegularWreathProduct`. All present in the files named. No PSH or Zelevinsky-type declaration exists in either library.
- Cross-roadmap citations resolved on main: SchurWeyl §§7.5, 7.6, 7.7; SymmetricFunctions §2.1; ReductiveGroups Layer 7d; FiniteReductiveGroups Layers 1, 4, 5 and §5.5; IntegralRepresentationsOfGeneralLinearGroups Layers 4–5; InductionRestrictionPartII §6.9; ClassicalGroupsPartII. HallAlgebraOfFiniteAbelianPGroups is an open new roadmap, named only as a deferral.
- Dependency check: `depcheck: 50 roadmaps, 219 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (11). The 20 elaborated signatures were compared with the README statements: no binder lost, each carries `P` and its hypotheses explicitly. Padding: decided by reading; no theorem restates a definition or closes from one library lemma.
- Downstream use: decomposition `H ≅ ⊗ H(ρ)`, 5 clauses: PSH-algebra → §1.1 / `PSHAlgebra`; `𝒞` → `IsPrimitive`; `H(ρ)` → §1.3 / `primaryBasis`; restricted tensor product of PSH-algebras → §1.3(2) prose only, named not statable in the docstring; basis bijection → `nonempty_equiv_layer_primaryBasis`.
- Downstream use: `R(G ≀ S_*) ≅ ⊗_{Irr(G)} Λ_ℤ` and the parametrisation of `Irr(G ≀ S_n)`, 6 clauses: `G ≀ S_n` → `TauCeti.WreathProduct`; `R(G_n)` → `TauCeti.virtualCharacters`; induction, restriction → Tau Ceti Induction modules; block embedding → §3.2 (C05); `Λ_ℤ` → SchurWeyl §7.5; class count → `card_conjClasses_wreathProduct`.
- Overlap check: read SymmetricFunctions (main), RepresentationTheory/SchurWeyl (main, and §§7.5–7.7 at an open revision's head); adjoint operators on `Λ` → SymmetricFunctions §2.1 (this roadmap owns the operator on an abstract PSH-algebra only); `ch` and the induction product → SchurWeyl §7.6 (consumed in §3.1(3)); nothing else shared.

Source independence: 16 passages compared with 1 source (Grinberg–Reiner), none shared; largest share Grinberg–Reiner, 12 of 12 locator groups; contents compared with Grinberg–Reiner: Layer 1 ↔ §§3.1–3.2 with §2.8, Layer 2 ↔ §3.3, Layer 3 ↔ §§4.3–4.5, not one to one at section level (nine sections against six; §§4.6–4.9 absent; the determinantal content of §2.2 is not in §3.3), the order being forced by the Needs lines (§1.3 on §§1.1–1.2, Layer 2 on Layer 1, §3.3 on Layer 2 and §3.2): independent. Macdonald and Zelevinsky were not read.

Research link: Zelevinsky's 1981 structure theory of PSH-algebras (LNM 869), as presented by Grinberg–Reiner (arXiv 2014, v7), which they apply to the characters of `S_n`, `Γ ≀ S_n` and `GL_n(𝔽_q)`; rests on the README's references and Grinberg–Reiner §§3–4.

## Not verifiable

- Macdonald, *Symmetric Functions and Hall Polynomials*, Chapter I, Appendix B: not readable from a legal place; cited in References only, no statement depends on it.
- Zelevinsky, LNM 869: not readable from a legal place; cited in References only. Whether it proves the determinantal classification of §2.2 intrinsically (repair (b) of R01) could not be checked.

## Source issues

- none

## For the human reviewers

- Scope: every locator in the README is to one text, Grinberg–Reiner's arXiv notes (arXiv:1409.8356v7); the two published references (Zelevinsky LNM 869, Macdonald) carry no locator and, by the description, were not read.
- Licence: the description says the name `mulAdjoint` follows `TauCeti.HallAlgebra.mulAdjoint` on Tau Ceti main (not at the pin) and mentions `leanprover-community/riemann-hypothesis` (`skew_mul`); I did not compare `TauCetiRoadmap/PSHAlgebras/Suggested.lean` with either.
