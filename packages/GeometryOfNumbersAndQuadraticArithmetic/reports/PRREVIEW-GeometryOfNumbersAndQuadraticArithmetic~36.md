# Review of GeometryOfNumbersAndQuadraticArithmetic (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 385 changed lines since `8703658`. Every statement the change adds or alters was recomputed (2.2.6, 2.4.7, 2.4.8, 2.5.7, 2.7.4–2.7.7, 2.9.2, 2.9.3a, 2.12.1–2.12.4, 2a.1–2a.5, 3.2.8, 3.2.9 and the two Lean statements of Layer 2a), the numerical Checks of 3.2.8 and 3.2.9 were recounted by enumeration, the Kirschmer 2016 and Stacks Project locators were read at their places, and every supplier citation of the changed sections was resolved; since the head the previous review read, the four items on the Witt decomposition and the local classification moved from 2.9 to the new 2.12.1–2.12.4, and no citation of the old numbers remains in the tree. No finding. There are three small corrections and one format note, none blocking; three facts are left for the human reviewers.

## C01 — Seven open pull requests change this README in conflict with this one, and the description states no order

A reader of either side cannot tell which is rebased on which. The heads of #4186, #4189, #4349, #4355, #4396, #4628 and #4629 each conflict with this head in `TauCetiRoadmap/GeometryOfNumbersAndQuadraticArithmetic/README.md` (among other files); the description of this pull request names none of them. Those seven rewrite citations and divide layers across the tree, while this one adds statements, so the lighter course is that they are rebased on this one once it merges. One sentence in the description saying so, or the opposite order if that is what is intended, would settle it.

## C02 — ReductiveGroups §9D.1, which 2.4.7 and 2.4.8 cite, is a different section at three other open heads

This pull request adds "9D.1 Unitary groups of Hermitian spaces" to ReductiveGroups, and 2.4.7, 2.4.8 and the Layer 2 dependencies cite it by that id. The heads of #4396, #4628 and #4629 each give ReductiveGroups a "9D.1 Groups of multiplicative type over a base" (with 9D.2–9D.9 after it). The second to merge renumbers its addition and its citations; if that is this pull request, the three citations here follow the new id.

## C03 — Untouched text: the scope paragraph still consumes the `𝔽₂` Arf algebra "under the supplier gap gap:finite-quadratic-arf"

In *Scope and ownership*, the paragraph "It leaves to other roadmaps, and cites" (README line 3256) says of GeometricTopology Layer 4.3.1 "consumed under the supplier gap gap:finite-quadratic-arf"; the same gap is named in the overview, in §6.8 and in the supplier contracts. The phrase is on `main` and this change does not touch it, so it is a remark for a separate pull request: a reader cannot tell from it whether GeometricTopology states the Arf invariant over `𝔽₂` with the properties listed. Either GeometricTopology 4.3.1 states them, and the words "under the supplier gap …" go; or the statement is added to GeometricTopology as a new section at the end of its Layer 4.3 and cited by its id; or §6.8 states the `𝔽₂` case itself.

## N01 — 2.5.7 could name the Tau Ceti theorem that is its inclusion case

Carried over. For a square matrix `A` of nonzero determinant over a principal ideal domain, the pinned Tau Ceti proves `length(Rⁿ/A·Rⁿ) = ord(det A)` (`Matrix.length_quotient_range_mulVecLin_eq_ord_det`, `TauCeti/RingTheory/Length/Determinant.lean`), which is `idx(A, gA) = v(det g)` when `gA ⊆ A`. The `*Needs:*` line of 2.5.7 (README line 503) lists only Mathlib; naming this theorem would tell an implementer that what remains is the integer-valued index without inclusion and its additivity.

## Previous findings

- none: the previous review, of `e47c8ec`, had no finding.
- C01 of that review (HermitianFormsAndLattices quotes 2.4.7 (c) and 2.4.8 (b) with "totally definite") — not repaired: deferred (D01).
- N01 of that review is written again above, with the file the theorem is in at the present pin.

## Deferred findings

- D01 — stands

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 2.2.6 gluing | ℤ: `Λ_2 = 2ℤ_(2)`, others `ℤ_(p)`; `Λ_p = pℤ_(p)` for all p | `⋂ = 2ℤ`, localizations recovered; second: `⋂ = 0`, not full | holds; finiteness needed | none |
| 2.4.7 (a) | n = 1; n = 0; `g′ ∈ U(K)·SU(𝔸_f)·g·K_L ⇔ det g′ ∈ U(1)(K)·det g·det K_L` | n = 1: SU trivial, classes ↔ double cosets; n = 0: one special genus, target uncountable | bijection for n ≥ 1 only, as stated | none |
| 2.4.7 (b), (c) | `S = ∞`; `S = ∞ ∪ {w}`; ℚ(i), `⟨1,1⟩`, w = 5 | `s = γ s_S k`, `kL = L`: `sL = γL`, resp. `γ(s_wL)` equal to L off w | holds; matches AA.4.2 hypotheses | none |
| 2.4.8 (a) | unimodular `Λ ≠ Λ′`; split w, position (1, −1) | `[Λ : Λ∩Λ(x)] = N𝔓 = [Λ(x) : Λ∩Λ(x)]`; `Λ′∩Λ(x) = (Λ′∩Λ) + Ox`, length drops by 1; split: lengths 1 and 2 | chain terminates; Check true | none |
| 2.4.8 (b) | unramified w, n = 2 | `⟨1,1⟩`: −det = −1, a unit, a norm: hyperbolic, `SU` noncompact | holds | none |
| 2.5.7 index | `K`: `(R, πR)`, `(R, π⁻¹R)`; `K²`: A, B, C of the Check | 1, −1; `idx(A,B) = 2`, `idx(B,C) = 0 − 2 = −2`, `idx(A,C) = 1 − 1 = 0` | additive without inclusions | none |
| 2.7.4 scale, norm, volume | ℍ over ℚ₂(i) and ℚ₂(√−3); `O_F e`, `H(e,e) = π` unramified | norm `Tr(O_F) = 2ℤ₂`, resp. `ℤ₂`; `L^∨ = π⁻¹L`, `𝔳 = πO_{F₀}` | Checks true | none |
| 2.7.5 Jordan | ramified q odd, a odd; rank-one `𝔓`-modular; ℚ₂(i) plane | `π_F^{−a}H` mod 𝔓: `B(x,x) = −B(x,x)`, alternating; `v_𝔓(H(x,x))` even; `H(x,x) ∈ 2ℤ₂` | (c) and Checks hold | none |
| 2.7.6 unimodular | split line, bases e, (π,1)e; ℚ₃(√−3) `diag(1,1)`, `diag(1,2)`; unramified `diag(1,π)` | Gram dets 1, π; residue forms `x²+y²` anisotropic, `x²−y²` isotropic over 𝔽₃; det odd | holds | none |
| 2.7.7 norm-maximal | ramified q odd: n = 1, n = 2 hyperbolic, n = 2 anisotropic; ℚ₂(i) plane | `rank L₀` = 1, 0, 2; `Tr(𝔓⁻¹) = O_{F₀}`, index q; `Tr(𝔓⁻¹) ⊆ ℤ₂` since `𝔇 = 𝔓²` | (c) and Checks hold | none |
| 2.9.2 determinant class | ℍ; `ℍ^r ⊥ ⟨a⟩`; ℚ(i), `⟨3⟩` | −1; `(−1)^r a`; 3 not a sum of two squares | holds | none |
| 2.9.3a Witt | 𝔽₄/𝔽₂ `⟨1,1⟩`; trivial involution; reflection and transvection formulas | `h((1,1),(1,1)) = 0`; alternating form has no orthogonal basis; `h(τy,τy) = h(y,y) + (μ+μ̄)N(h(u,y))` | holds in every characteristic | none |
| 2.12.1 Witt decomposition | x isotropic, `h(x,y) = 1`, `μ + μ̄ = −h(y,y)` | `h(y+μx, y+μx) = 0`; ℚ(i): `⟨1,1⟩` anisotropic | holds | none |
| 2.12.2 Jacobson | ℂ/ℝ `⟨1,−1⟩`; ℚ(i) `⟨1⟩`, `⟨2⟩`, `⟨3⟩` | `q_h = ⟨1,1,−1,−1⟩`; `2 = N(1+i)`; `x²+y² ≠ 3` over ℚ | holds | none |
| 2.12.3 local classification | ℚ₃(i): `⟨1,1⟩`, `⟨1,3⟩`; ℚ₂(i): 3 | −1 norm, −3 not; `(3,−1)₂ = −1`; n = 2r: isotropic part iff `(−1)^r det ∈ N` | holds, dyadic included | none |
| 2.12.4 Witt index | `ℍ^r`; n = 2 | `(−1)^{r(2r−1)}(−1)^r = 1`; `sgn = χ(−det)` | holds | none |
| 2a.1 Hasse principle | ℚ(i): `⟨1,1⟩` vs `⟨1,2⟩`, `⟨1,3⟩`; ℚ(√−3): `⟨1,1⟩` vs `⟨1,2⟩`; n = 0 | classes 1, 2 = N(1+i), 3 nontrivial at 3; `(2,−3)₃ = −1`; both sides true | holds | none |
| 2a.2 existence | ℚ(√−3), n = 2: `δ₂` alone; `⟨1,2⟩`; n = 1 with `s_w ∈ {0,1}` | product −1, no space; `δ₂·δ₃`: (−1)(−1) = 1; `a_n` sign `(−1)^{s_w}·(−1)^{s_w−1}` | holds | none |
| 2a.3 coherence | ℚ(i) `⟨1,1⟩`, change at ∞, then at 2 | `(−1,−1)₂ = −1`; one change: product −1; two: +1 (ℍ) | holds | none |
| 2a.4 embeddings, isotropy | `⟨1,1,−1⟩`, `⟨1,1,1⟩`; line at a split place | `(1,0,1)` isotropic; definite at ∞; `h(x,x) = 0` forces a zero component | holds; dimension ≤ 1 both sides false | none |
| 2a.5 subspaces | `⟨1,1,1⟩` over ℚ(i): `Ee₁`, `E(e₁+e₂)`, `E(e₁+e₂+e₃)` | `⟨1⟩ ≅ ⟨2⟩`; `⟨3⟩` differs at 3 | holds | none |
| 3.2.8 densities | ramified ℚ₃(√−3) `⟨1⟩` mod 3, 9, 27; unramified ℚ₂(√−3) `⟨1⟩` mod 2, 4, 8; ℚ₃(i), `H = x̄y/3` | counts 6, 18, 54: β = 2; 3, 6, 12: β = 3/2 = 1 + 1/q; difference of valuation N − 1 | Checks true | none |
| 3.2.9 (a) | ℚ₂(√−3): `⟨1,1⟩` mod 2, 4; `⟨1,2⟩` mod 2, 4, 8; `⟨1⟩⊥⟨2⟩⊥⟨4⟩`; split q = 3 | 18, 288: 9/8; 48, 1152, 18432: 3, 9/2, 9/2; `2⁵(3/2)³ = 108`; `3⁵(2/3)² = 108`, `9(2/3)² = 4` | formula and Checks agree | none |
| 3.2.9 (b) | ℚ₃(√−3): `⟨1,1⟩`, `⟨1,2⟩` mod 3, 9; `⟨1,1,1⟩` | 216, 17496: 8/3; 108, 8748: 4/3; `48/27 = 16/9`; exponent `q^{−n(n−1)/2}` matches `|O^±_{2r}|`, `|O_{2r+1}|` | holds | none |
| Lean `hermitian_congr_iff_forall_place` | n = 0; split and complex places | both sides true; `E ⊗ K_v ≅ K_v × K_v`, involution the exchange | equals 2a.1 in Gram matrices | none |
| Lean `exists_hermitian_localizations_iff` | split place; real inert place; infinite exceptional set | every unit `(a,a) = (a,1)(1,a)` a norm; norm iff positive; excluded by the finiteness hypothesis | equals 2a.2 in Gram matrices | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.4.7, 2.4.8 | ReductiveGroups 9D.1 | yes, at this head (added by this pull request) | yes: `U(V)`, `SU(V)` simply connected form of `SL_n`, `U(1)`, `det` onto with kernel `SU(V)` | stated for n ≥ 1; 2.4.7 uses it only there |
| 2.4.7 | AdelicAlgebraicGroups AA.1 | yes | yes: finite adelic points | unchanged use |
| 2.4.7 | AdelicAlgebraicGroups AA.3.4 (*class-number-finite*) | yes | yes: `G(F)\G(𝔸_f)/U` finite for every linear algebraic group | applied to `U(1)` |
| 2.4.7 | AdelicAlgebraicGroups AA.4.2 (*strong-approximation-sufficiency*) | yes | yes: connected, absolutely almost simple, simply connected, `G_S` noncompact | hypotheses checked in the proof of 2.4.7 |
| 2.7.6 | ClassFieldTheory Layer 6 | yes, on main | yes: units map to 1, `x ↦ Frob^{v(x)}` for unramified extensions | |
| 2.12.2 | QuadraticFormInvariants Layers 0, 1 | yes, on main | yes: diagonal calculus; Witt cancellation in characteristic not 2 | |
| 2.12.3 | ClassFieldTheory §6.1 (`localArtinEquiv`) | yes, on main | yes: norm index two for a quadratic extension | |
| 2a.1 | GlobalQuadraticForms 4.3, 6.3 (6.1 in a Check) | yes, on main | yes: `⟨1, −d⟩` represents a locally everywhere iff globally; isometry of regular forms at finite and real places | |
| 2a.2, 2a.3 | GlobalQuadraticForms 4.1, item 3 | yes, on main | yes: localized product formula; sign prescription with prescribed second argument | |
| 2.4 | GlobalQuadraticForms Layer 6 | yes, on main (6.1–6.3) | yes: representation and Hasse–Minkowski isometry of rational quadratic spaces, used by 2.4.1 when the spaces vary | citation in text the change leaves as it was |
| 2.4 | QuadraticFormInvariants Layer 6 | yes, on main (6A–6E) | yes: forms over a nonarchimedean local field, Hilbert symbol, Hasse invariant, local classification, used by 2.4.1 and 2.4.2 | citation in text the change leaves as it was |
| 2.4 | SpinRepresentations Layer 2 (in the RepresentationTheory family) | yes, on main (2.2) | yes: `CliffordAlgebra.spinToSpecialOrthogonal` into the native `SO(Q)` with 2 invertible, used by 2.4.3 for the spin image | citation in text the change leaves as it was |
| 2.9 | QuadraticFormInvariants Layers 4, 9 | yes, on main | yes: Layer 4 the Witt ring of a field, for the orthogonal case of 2.9.4; Layer 9 the Scharlau transfer along a nonzero functional, for 2.9.6 | citations in text the change leaves as it was |

- Source locators read against the text: 17 in Kirschmer 2016 (Definitions 2.1.3, 2.3.3, 4.2.2, 5.2.1; Theorems 2.1.4, 2.4.1, 3.2.3, 3.3.3, 3.3.6, 4.2.4, 5.1.3, 5.4.14; Corollaries 3.2.4, 5.1.4, 5.2.8; Proposition 3.3.5; Lemmas 3.5.2–3.5.3; Remark 3.4.2 (3); §10.1), each on the printed page given; 3 in the Stacks Project (tags 02MG, 02MH, 02MI are Definition 10.121.5 and Lemmas 10.121.6 and 10.121.7); Gan–Hanke–Yu 2001 for the meaning of "maximal". Seeded targets falling in the change: 2.2, 2.4, 2.7 and 3.2; the other eleven are untouched.
- Library declarations opened at the pin: `Submodule.exists_smith_normal_form_of_le` (`Mathlib/LinearAlgebra/FreeModule/PID.lean`), `Module.length` (`Mathlib/RingTheory/Length.lean`), `Algebra.IsQuadraticExtension`, `Matrix.det_conjTranspose`, `LinearMap.IsOrthoᵢ`; Tau Ceti `QuadraticForm.atFinitePlace`, `QuadraticForm.atRealPlace`, `TauCeti.hilbertSymbol_productFormula`, `TauCeti.NumberField.QuadraticForm.exists_hilbertSymbol_eq_ite`, `TauCeti.GlobalNumberFields.weakApproximation_denseRange`, `Matrix.length_quotient_range_mulVecLin_eq_ord_det`: all present.
- Cross-roadmap citations resolved: the thirteen rows above (the SpinRepresentations row re-read on main: Layer 2, §2.2); in the other folders of this pull request, 0 citations of the former ids 2.9.3b, 2.9.3c, 2.9.4a, 2.9.4b remain, and citations of §§2.12.1–2.12.4 resolve.
- Record: against the README at `8703658`, no layer or item is removed or renumbered; Layer 2a and §2.12 are new ids; §2.9 keeps its id with a wider title, and no roadmap links to its former anchor.
- Elaboration: `Suggested.lean` elaborates at the pins with 23 `sorry` warnings and no error; the two new theorems carry every binder in their own signatures, and neither closes by one tactic (each is Landherr's theorem).
- Automatic checks: all passed. Dependency check: `depcheck: 37 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line (run again for this report). Item-level order checked by hand: 2.9.3a → 2.9.3 → 2.7.1; 2.12.3 → 2.9.2, 2.9.3a, 2.12.1; 2.7.4 → 2.9.2; 2.7.6 → 2.12.3; 2.4.7 → 2.7.4, 2.9.3a; no cycle.
- Changes outside roadmap folders against the base: none.
- The pull request's text: its sentence on this roadmap (Layer 2a; §§2.4.7–2.4.8, 2.7.4–2.7.7, 2.9.2, 2.9.3a, the new §2.12 with 2.12.1–2.12.4, §2.9 retitled with wider standing hypotheses; §§2.2.6, 2.5.7, 3.2.8–3.2.9) agrees with the head.

Downstream use: Landherr's Hasse principle (README summary, 2a.1), 5 clauses: quadratic extension of number fields → Mathlib `Algebra.IsQuadraticExtension`, `NumberField`; hermitian Gram matrices → `Matrix`, 2.9.2; completions at finite and infinite places → Mathlib `adicCompletion`, `InfinitePlace.Completion`; local congruence over `E ⊗ K_v` → `Algebra.TensorProduct.map`; proof inputs → GlobalQuadraticForms 4.3, 6.3 and 2.12.2, 2.12.3. Stated in `Suggested.lean`.

Overlap check: read HermitianFormsAndLattices (on main and at this head), HermitianKTheoryOfPoincareCategories, SuccessiveMinima; Landherr's theorem, special genera, neighbours, Jordan splittings and hermitian local densities are owned here at this head, and HermitianFormsAndLattices §§3.1–3.2 and its Layer 5 cite them as `*Corollary of:*`; nothing shared with the other two.

Source independence: changed passages only; 13 passages compared with 2 sources (Kirschmer 2016, 12; Stacks Project §10.121, 1), none shared; largest share Kirschmer 2016, 20 of 55 locators in the change; contents compared with Kirschmer 2016 because Layer 2a is new: independent (its §2.4 is one theorem against five sections here; its Chapters 3, 4, 5 appear here as 2.7 and 2.12, 3.2.8–3.2.9, 2.4.7–2.4.8, in another order). The body of Voight2026 was not read.

Research link: Layer 2a and 2.4.7–2.4.8, 2.7.4–2.7.7, 2.12, 3.2.8–3.2.9 state Landherr's classification (1936), Jacobowitz's local theory (1962), Shimura's special genera (1964) and the Gan–Yu densities (2000), used by the hermitian mass formula (Gan–Hanke–Yu 2001; Kirschmer 2016, Chapter 4) and Kudla's coherent collections (1997). Rests on the README's sources and Kirschmer 2016.

## Not verifiable

- Voight2026 (Theorem 9.4.9, Lemma 9.5.3, Definition 9.6.1, Lemma 9.6.4, cited by 2.2.6 and 2.5.7): the book's text is not among the texts held for this roadmap; its author's errata list confirms that Theorem 9.4.9 and Lemma 9.6.4 exist with these subjects. Both statements were checked by computation, and 2.5.7 against the Stacks Project.
- Landherr 1936, Jacobson 1940, Jacobowitz 1962, Shimura 1964, Kneser 1957, O'Meara 1963, Scharlau 1985, Knus 1991, Witt 1937, Gan–Yu 2000, Hironaka 1998, Braun 1941, Kudla 1997, Harris–Kudla–Sweet 1996, Hoffmann 1991, Schiemann 1998: no open legal copy was read; the statements they are cited for were checked by computation and, where it states them, against Kirschmer 2016.

## Source issues

- none

## For the human reviewers

- Decision applied (published theorems live in the general roadmaps): Landherr's theorem, on `main` in HermitianFormsAndLattices §§3.1–3.2, is stated here in 2a.1–2a.2; those sections remain there as corollaries citing 2a.1–2a.2, and both `Suggested.lean` files declare the Gram-matrix statements, each in its own namespace.
- The change's most-cited source, Kirschmer 2016, is a Habilitationsschrift on its author's page (README References); the refereed sources it quotes for these theorems (Landherr 1936, Jacobowitz 1962, Shimura 1964, Gan–Yu 2000) are paywalled and were not read.
- Not tested: the body of Voight2026, cited for 2.2.6 and 2.5.7, was not read (only its errata list); its wording was not compared.
