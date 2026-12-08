# Review of FiniteGelfandPairsAndZonalPolynomials (pull request #4806 at af78b91)

**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired (SpecialFunctionsGroupModels §5.1 is cited and compared in §1.2, and the Layer 2 headlines are now in `Suggested.lean`), and every formula, Check and Lean statement was recomputed on small cases (trivial group, C₂, S₃, n = 0, 1, 2, 3) with no false statement found. There are six small corrections and two format notes, none blocking. Macdonald's book could not be read legally, so no locator was checked against its text; that, and the arrangement of the layers against its Chapter VII, is left to the human reviewers.

## C01 — `gelfand_iff_normalized` holds by unfolding the two definitions and cancelling the nonzero factor, so as a target it asks an implementer for nothing

On a copy of the file, replacing its `sorry` by `simp [IsGelfandPair, convolution, funext_iff, hcard]` closes it against the pins; the other six theorems stay open under the one-tactic probes (`simp` with the definitions, `rfl`, `infer_instance`, `aesop`). If it is kept as the sanity check that the counting and the probability predicates agree, say so in its docstring; otherwise the sentence of §1.2 ("records the nonzero-order adapter", line 62) carries it and the declaration can go.

## C02 — Two Lean statements assume more than the mathematics needs: characteristic zero in `gelfand_iff_fixed_dimension`, and `ℂ` in `matching_isGelfandPair`

The equivalence "commutative ⇔ every irreducible has `dim V^K ≤ 1`" uses only that `k[G]` is split semisimple: for `k` algebraically closed with `|G|` invertible, `e_K k[G] e_K ≅ End_G(Ind 1)^op` is a product of matrix algebras of sizes `dim V^K` (Maschke, Schur, Frobenius reciprocity), exactly as in characteristic zero. So `[CharZero k]` can be `(hcard : (Fintype.card G : k) ≠ 0)`, and the Conventions' "algebraically closed field of characteristic zero" can say "algebraically closed with `|G|` invertible". (Algebraic closure is needed: over ℚ with G = C₃, K = 1 the algebra is commutative and the 2-dimensional irreducible has `dim V^K = 2`.)

The predicate `IsGelfandPair` is now counting convolution over any field, and `gelfand_trick` in the same file is field-free; since inversion preserves the coset type (§2.1), the matching pair is Gelfand over every field. `matching_isGelfandPair` states it for `k := ℂ` only; a field variable in place of `ℂ` states what §2.1 proves.

## C03 — §1.3 defines the spherical functions `ω_π` without saying how they relate to `IsSphericalFunction` of SpecialFunctionsGroupModels §5.2

§1.2 and "Ownership and dependencies" now compare the Gelfand predicate with §5.1 of that roadmap, but its §5.2 (the predicate: bi-invariant, value 1 at the identity, `∫_K φ(xky) dν(k) = φ(x)φ(y)`) and §5.3 (matrix coefficients of the K-fixed unit vector are spherical) are the compact-group form of §1.3, and are not mentioned. The finite `ω_π` is an instance: with `P_K` the projection onto the fixed line, `|K|⁻¹ Σ_k ω_π(xky) = tr(π(x) P_K π(y) P_K) = ω_π(x) ω_π(y)`. One sentence in §1.3 or in the ownership paragraph would do: over ℂ each `ω_π` satisfies the §5.2 predicate for the discrete topology and the uniform probability measure on K, and what §1.3 adds is the character formula, the idempotents and the finite inversion and Plancherel formulas.

## C04 — §3.1 uses `ch'` and "his averaging basis φ_μ" without defining either

A reader without the book cannot tell which map is meant, and the factor `|H_n|⁻¹` depends on it. The formulas of §3.1 are consistent with exactly one reading, which the text could state: `ch'(f) = Σ_{g∈S_(2n)} f(g) p_(type(g))`, where type(g) is the coset type of §2.1. Then `|H_n|⁻¹ ch'(ω_λ) = Σ_μ (|H_n g_μ H_n|/|H_n|) ω_λ(g_μ) p_μ` is the displayed `Z_λ`; `|H_n|⁻¹ ch'` is an isometry from the counting pairing to `⟨·,·⟩_2` because `(|H_n|/(2^ℓ(μ) z_μ))² · 2^ℓ(μ) z_μ = |H_n g_μ H_n|`; and `ch'` sends `φ_μ` to `p_μ` exactly when `φ_μ` is the indicator of the double coset divided by its size. Say so (or give Macdonald's definitions, if they differ by a scalar, with the scalar).

## C05 — The stable ring is attributed to MacdonaldPolynomials §3.1, which itself takes it from SchurWeyl §7.5

"Native target signatures" (line 204) and the module docstring of `Suggested.lean` say that the stable symmetric-function ring and the Jack basis are "supplied by MacdonaldPolynomials §3.1". At its head, the *Needs:* line of MacdonaldPolynomials §3.1 reads "SchurWeyl §§7.5,7.9 for the stable ring and power-sum presentation", and this README's own §3.1 names "SchurWeyl/SymmetricFunctions stable graded ring". The carrier that is missing for `Z_λ = J_λ^(2)` is the Jack basis (neither pinned library has one); write "the stable ring of SchurWeyl §7.5 and the Jack basis of MacdonaldPolynomials §3.1".

## C06 — §3.2 names the leading coefficient of `Z_λ` but not the triangularity that the comparison with the Jack basis needs

"Establish the dominance-leading coefficient of Z_λ" (line 156) gives one of the three properties that characterise `J_λ^(2)`; orthogonality is the previous sentence; the third, that `Z_λ` lies in the span of the `m_μ` with `μ ≤ λ`, is not stated, and without it the uniqueness of MacdonaldPolynomials §3.1 does not apply. State both, with the value: `Z_λ = c_λ(2) m_λ + Σ_(μ<λ) (…) m_μ`, `c_λ(2) = ∏_(s∈λ)(2a(s)+l(s)+1)`. (n = 2: `Z_(2) = 3m_(2) + 2m_(1,1)`, `Z_(1,1) = 2m_(1,1)`.)

## N01 — Form of the Lean file

`convolution_biinvariant` is stated for the normalized product, which is identically zero when the characteristic divides `|G|`; stated for `rawConvolution` it has content in every characteristic and implies the present form. `variable {k G : Type u}` puts the field and the group in one universe (and the modules of `gelfand_iff_fixed_dimension` in the same one), which the README's "any field" does not say. §1.2 calls `gelfand_iff_fixed_dimension` "the last equivalence"; it states the first condition against the third.

## N02 — Typography and timeless text

Missing spaces before numerals ("pp388–390", "ed.,1995", "Chapters2–3", "shapes(4),(2,2)"); "at the elaboration baseline" and "awaits" in "Native target signatures" describe a moment rather than the roadmap.

## Questions for the author

- §2.2 cites "I.7 Example 4 and I.8 Examples 5, 6(a)" for `h_n[h_2] = Σ s_(2λ)`. Is Example 5 of I.8 the intended one, or the even-partition Schur sum among the examples of I.5? I could not open the book to check.

## Verified sound

Previous review (at 9cbbf1f), finding by finding: R01 repaired (§1.2: "prove our `IsGelfandPair` equals its predicate for the discrete topology and Haar probability measure"; ownership paragraph names §5.1). R02 repaired (`matching_isGelfandPair`, `card_doubleCosets`, `matching_specht_fixed_dimension` added; docstring names `Z_λ = J_λ^(2)` as not statable). C01–C07 repaired (centralizer theorem cited; inversion and Plancherel formulas and the pairing stated; explicit map `F_f(φ)=φ⋆f` with `F_f∘F_g=F_(g⋆f)`; layers named, trace formula replaces the unit vector; predicate on counting convolution; "listed under References"; description rewritten). N01, N03, N04 repaired; N02 partly (N02 above).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: identity, adapter f ↦ f/|G| | K = G; left-invariant g | `(1_K⋆g) = (|K|/|G|) g`; `φ(f)∗φ(g) = φ(f⋆g) = (f∗g)/|G|²` | identity `(|G|/|K|)1_K` correct | none |
| 1.1 `F_f(φ)=φ⋆f` | associativity; unit; SR.1.2 normalisation μ(K)=1 | `F_f∘F_g = F_(g⋆f)`; `F` of `(|G|/|K|)1_K` is id; `f ↦ (|K|/|G|)f` sends it to `1_K` | anti-multiplicative into End_G, as stated | none |
| 1.2 three conditions; `gelfand_iff_fixed_dimension` | trivial G; S₃, K=1; S₃, K=C₂; ℚ, C₃, K=1 | commutative, dims 1; noncommutative, dim 2; dims 1,1,0, two double cosets; commutative but dim 2 | iff holds over alg. closed; closure needed | C02 |
| 1.2 `gelfand_trick` | any field; reindex w = yx⁻¹ | `(f*g)(x) = (g*f)(x⁻¹) = (g*f)(x)` with no division | true in every characteristic | none |
| 1.2 comparison with SpecialFunctionsGroupModels §5.1 | z = xy⁻¹ | `|G|⁻¹Σ_y f(xy⁻¹)g(y) = |G|⁻¹Σ_z f(z)g(z⁻¹x)` = its `conv μ f g` | same predicate over ℂ | none |
| `gelfand_iff_normalized` | one `simp` with the definitions and `hcard` | closes | holds by unfolding | C01 |
| `convolution_biinvariant` | y = y′b; char dividing order | `f(axby⁻¹)g(y) → f(xy′⁻¹)g(y′)`; zero function | true; not closed by one tactic | N01 |
| 1.3 spherical basis and inversion | matrix coefficient of fixed unit vector; C₂; f = ω_ρ; value at e | `ω⋆ω = ω/d`, `⟨ω,ω⟩ = 1/d`; sign⋆sign = sign; coefficient `d·(1/d)`; `Σ d_π = |G|/|K|` | correct | C03 |
| 2.1 double-coset sizes; `card_doubleCosets` | n = 0,1,2,3 | counts 1,1,2,3 = p(n); n=3 sizes 384+288+48 = 720, cosets 8+6+1 = 15 = 5!! | correct | none |
| 2.1 order of H_n | `nat_card_centralizer`, cycle type 2ⁿ | `0! · 2ⁿ · n!` | correct | none |
| `matching_isGelfandPair` | n = 0, 1; field-free route | trivial group; H = S₂; inversion keeps type, then `gelfand_trick` | true over every field | C02 |
| 2.2 decomposition; `matching_specht_fixed_dimension` | n = 0; n = 1: (2), (1,1); n = 2: all five shapes | 1; 1, 0; (4):1, (2,2):1, others 0 (index 3 = 1+2) | correct; pinned `spechtModuleℂ` has parts as rows, `S^(n)` trivial | none |
| 3.1 `Z_λ`, isometry, integrality | n = 1, 2; general norm | `p_1`; `p_1²+2p_2`, `p_1²−p_2`; `Σ_μ |H g_μ H| |f(g_μ)|² = Σ_g |f(g)|²`; coefficient 2·(−1/2) = −1 | correct under the reading of C04 | C04 |
| 3.2 norm | n = 2 | 8+16 = 24 = 4!/1; 8+4 = 12 = 4!/2 | correct | none |
| 3.2 `Z_λ = J_λ^(2) = c_λ(2) P_λ^(2)` | λ = (2), (1,1) | `3m_2+2m_11`, c = 3; `2m_11`, c = 2; triangular | agrees with MacdonaldPolynomials §3.1 | C05, C06 |
| 3.2 hook product | 2λ = (4), (2,2) | (3·4)(1·2) = 24; (2·3)(1·2) = 12 | `h(2λ) = (2n)!/dim` | none |

- Downstream use: `Z_λ = J_λ^(2) = ∏(2a+l+1) P_λ^(2)` (README §3.2, the summary's goal), 6 clauses: Z_λ → §3.1; ω_λ → §§1.3, 2.2; g_μ and coset type → §2.1; p_μ and the stable ring → SchurWeyl §7.5; J, P, c_λ, the form at α = 2 → MacdonaldPolynomials §3.1 (open, new roadmap); hook formula → SchurWeyl Layer 5. Not statable at the pins (no Jack basis), as the docstring says.
- Downstream use: `(S_(2n), H_n)` is Gelfand and `(S^μ)^(H_n)` has dimension 1 or 0 (README §§2.1–2.2), 5 clauses: predicate → `IsGelfandPair` in the file; H_n → Mathlib `Subgroup.centralizer`; double cosets → Mathlib `DoubleCoset.Quotient`; Specht module → Tau Ceti `TauCeti.spechtModuleℂ`; invariants → Mathlib `Representation.invariants`. All three statements are in `Suggested.lean`.
- Source locators checked against the text: 0 of 7 (see Not verifiable).
- Library declarations opened at the pins: `Representation.IsIrreducible`, `Representation.invariants`, `Equiv.Perm.nat_card_centralizer` (`Mathlib/GroupTheory/Perm/Centralizer.lean`), `DoubleCoset.Quotient`, `YoungDiagram.ofPartition` (`Mathlib/Combinatorics/Enumerative/Partition/YoungDiagram.lean`), `TauCeti.spechtModuleℂ` (`TauCeti/RepresentationTheory/Symmetric/Specht/Complex.lean`), the trivial-representation theorem of `Specht/Extremes.lean`, `TauCeti.frobeniusCharacteristic`; no Gelfand-pair or Jack declaration in either library.
- Cross-roadmap citations resolved: SmoothRepresentationsOfLocalGroups SR.1.2 (both labels), SpecialFunctionsGroupModels §§5.1–5.2, CharacterTheory Layers 2–3, InductionRestriction Layer 2, SchurWeyl Layers 4–6 and §§7.5–7.6, SymmetricFunctions §§4.3–4.5, 4.7 (all on main); MacdonaldPolynomials §3.1 at its open head (`c_λ(α) = ∏(α a + l + 1)` matches).
- Dependency check: `depcheck: 48 roadmaps, 179 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder. The worker's automatic checks all passed on this head.
- Elaboration: `Suggested.lean` elaborates with seven `sorry` warnings and nothing else; no `set_option`, no sorried data. The eleven elaborated types were compared with the README: `BiInvariant` needs neither the field structure nor finiteness (harmless); nothing else lost a binder. One-tactic probes: one of seven closes (C01).
- Pull request text: pins (Tau Ceti 2fd255d, Mathlib 1b1ccf4, Lean 4.36.0-rc2), "seven `sorry` targets" and the stated dependency on MacdonaldPolynomials agree with the head.

Overlap check: read MacdonaldPolynomials, DoubleAffineHeckeAlgebras, AffineHeckePolynomialRepresentations, PSHAlgebras, SymmetricFunctions, SpecialFunctionsHigherSpheres, FiniteReductiveGroups, and by object SpecialFunctionsGroupModels and SmoothRepresentationsOfLocalGroups; Jack functions: MacdonaldPolynomials §3.1; plethysm and cycle index: SymmetricFunctions; double-coset algebra and its endomorphism comparison: SmoothRepresentationsOfLocalGroups SR.1.2; locally compact Gel'fand pairs and spherical functions: SpecialFunctionsGroupModels §§5.1–5.3 (cited for §5.1; C03 for §5.2); the finite algebraic criterion, the matching pair and the zonal characteristic: this roadmap, no other owner found. Ownership was checked against the open pull requests whose files were available.

Source independence: 0 passages compared with 0 sources (Macdonald's text could not be read legally); largest share Macdonald 1995, 7 of 7 layer locators; contents not compared with the text (by number only: Layer 1 ↔ VII.1, Layers 2–3 ↔ VII.2; the order is forced by the *Needs:* lines §1.2 → §2.1 → §2.2 → §3.1 → §3.2).

Research link: The target is Macdonald 1995, Ch. VII §2: the zonal polynomials of (S_2n, H_n) are the Jack functions at α = 2; it consumes the Jack construction of MacdonaldPolynomials §3.1 (Macdonald; Stanley 1989). Rests on the README and the MacdonaldPolynomials README.

## Not verifiable

- Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed.: VII.1 pp. 388–390 and (1.1)–(1.10); VII.2 (2.1)–(2.23), pp. 401–408; I.7 Example 4, I.8 Examples 5, 6(a); VI.10. No legal copy: the publisher's copy is not open, and the only copy found is on a third person's course page, which was not used. All seven sampled targets rest on it; their mathematics was computed, their locators were not checked. This includes the convention claims about the book (unnormalised convolution in VII.1, `conj(χ_π)` in (1.3), the counting pairing at (2.12)).
- Serre, *Linear Representations of Finite Groups*: cited only for background consumed through other roadmaps; not opened.

## Source issues

- none

## For the human reviewers

- **Not tested.** Every locator is to Macdonald 1995, Ch. VII §§1–2, unreadable here. §§1.1–1.3 cite VII.1 (1.1)–(1.10) and §§2.1–3.2 cite VII.2 (2.1)–(2.23) in consecutive runs; wording and arrangement were not compared with the text.
- **Scope.** The roadmap formalises two sections of one textbook chapter; README "References" lists no research article. The link to Jack functions runs through MacdonaldPolynomials, an open pull request by the same author.
- **Licence.** README "Authorship and sources" and the description say the author's own copy of Macdonald was checked for VII.1–VII.2; this review could not confirm any locator.
