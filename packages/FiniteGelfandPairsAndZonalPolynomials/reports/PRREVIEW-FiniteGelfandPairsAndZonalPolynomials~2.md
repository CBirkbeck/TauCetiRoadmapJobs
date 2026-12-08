# Review of FiniteGelfandPairsAndZonalPolynomials (pull request #4806 at 9cbbf1f)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons of ownership and coverage rather than of truth: every formula of the README was recomputed (n = 1, 2, small groups) and none is wrong. A roadmap on main, SpecialFunctionsGroupModels §5.1, already owns Gel'fand pairs and Gel'fand's criterion and is not cited, and the headline "(S_2n, H_n) is a Gelfand pair" is statable with the file's own definitions but absent from `Suggested.lean`. There are seven small corrections and four format notes, none blocking. Macdonald's book could not be read legally, so no locator was checked against the text and the arrangement of the layers against its Chapter VII is left to the human reviewers.

## R01 (P2) — Gel'fand pairs and Gel'fand's criterion are already owned by SpecialFunctionsGroupModels §5.1 on main, which the README neither cites nor distinguishes itself from

A reader finds two roadmaps that each define "bi-invariant", "convolution", "Gelfand pair" and prove the inversion criterion, with no statement of how they relate, and an implementer will build the finite case twice. SpecialFunctionsGroupModels §5.1 (README, "Bi-invariant convolution and Gel'fand's criterion"; `IsBiInvariant`, `conv`, `IsGelfandPair`, `isGelfandPair_of_antiAut` in its `Suggested.lean`) states: on a unimodular locally compact group with compact K, a continuous involutive anti-automorphism σ with σx ∈ KxK gives a Gel'fand pair. A finite group with the discrete topology and normalised counting measure satisfies every hypothesis, and σ = inversion is the Gelfand trick of §1.2. The conventions agree: there `(f*h)(x) = ∫ f(y) h(y⁻¹x) dμ(y)`; here `|G|⁻¹ Σ_y f(xy⁻¹) g(y)`, and the substitution y ↦ y⁻¹x turns one into the other with μ the Haar probability measure. So over ℂ, `gelfand_trick` is an instance of the statement on main. The paragraph "Ownership and dependencies" says only that "Compact or locally compact spherical analysis is outside scope".

What this roadmap has that main lacks is real: the criterion over an arbitrary field with no topology or measure, the multiplicity-free equivalence of §1.2, and the finite spherical basis. The smallest repair is in "Ownership and dependencies" and §1.2: cite SpecialFunctionsGroupModels §5.1 as the owner of the locally compact notion and criterion, say in one clause that the finite statement is kept as the algebraic variant over a general field, and add to §1.2 the comparison that over ℂ the finite predicate is the §5.1 predicate for the discrete topology and the Haar probability measure (so the two never drift apart).

## R02 (P2) — The headline "(S_2n, H_n) is a Gelfand pair, with double cosets indexed by the partitions of n" is statable at the pins and is not in `Suggested.lean`, and the module docstring does not say which headlines are not statable

The Lean file is the acceptance test, and as it stands it tests only Layer 1: nothing in it mentions the pair the roadmap is named for. The module docstring says the matching graph and the zonal characteristic are "constructed in README Layers2–3", which names neither the headlines left out nor the carrier each lacks. With the file's own `IsGelfandPair` and Mathlib's `Subgroup.centralizer`, `DoubleCoset.Quotient` and `Nat.Partition`, the following elaborated against the pinned Mathlib (only `sorry` warnings), appended to a copy of the file:

```lean
theorem matching_isGelfandPair (n : ℕ) (τ : Equiv.Perm (Fin (2 * n)))
    (hτ : τ * τ = 1) (hfix : ∀ i, τ i ≠ i) :
    IsGelfandPair (k := ℂ) (Subgroup.centralizer {τ}) := by
  sorry
theorem card_doubleCosets (n : ℕ) (τ : Equiv.Perm (Fin (2 * n)))
    (hτ : τ * τ = 1) (hfix : ∀ i, τ i ≠ i) :
    Nat.card (DoubleCoset.Quotient
      (Subgroup.centralizer {τ} : Set (Equiv.Perm (Fin (2 * n))))
      (Subgroup.centralizer {τ})) = Nat.card (Nat.Partition n) := by
  sorry
```

The repair is to state the Layer 2 headline in this or a better form (H_n as the centralizer of a fixed-point-free involution is the README's own second description in §2.1), and to have the module docstring name the headlines that are not statable with the missing carrier: `Z_λ = J_λ^(2)` lacks the Jack functions and the stable ring (neither pinned library has a Jack function; MacdonaldPolynomials §3.1 is still a plan). The pinned Tau Ceti has Specht modules and a Frobenius characteristic (`TauCeti/RepresentationTheory/Symmetric/Specht/`, `FrobeniusCharacteristic.lean`), so the docstring should also say whether the decomposition of §2.2 is statable; I did not write that one out.

## C01 — The order of H_n in §2.1 is a corollary of a Mathlib theorem that is not cited

"Prove |H_n|=2^n n!" is listed as a target. Mathlib's `Equiv.Perm.nat_card_centralizer` (`Mathlib/GroupTheory/Perm/Centralizer.lean`) gives the order of the centralizer of any permutation from its cycle type; for cycle type 2ⁿ on 2n points, `simp` with that theorem leaves `(2n − 2n)! · 2ⁿ · n! = 2ⁿ · n!`. Cite it in the *Needs:* line of §2.1 and say the order is read off from it.

## C02 — "Spherical Fourier inversion and its double-coset Plancherel weights" in §1.3 is named but not stated

An implementer cannot tell which formula is the target. With the README's own normalisations (`⟨ω_π,ω_π⟩_G = 1/dim π`) the statements would be: for bi-K-invariant f, `f = Σ_π (dim π) ⟨f,ω_π⟩_G ω_π` over the spherical π, and `⟨f,f⟩_G = Σ_π (dim π) |⟨f,ω_π⟩_G|²`. Write the two formulas, and define the pairing `⟨f,g⟩_G = |G|⁻¹ Σ_x f(x) conj g(x)` in the Conventions, where it is used but not introduced.

## C03 — The comparison with `End_G(Ind_K^G 1)` in §1.1 is asked for as "the appropriate opposite-endomorphism comparison" without the map

Because g ↦ g⁻¹ is an anti-involution of the double-coset algebra (stated in SmoothRepresentationsOfLocalGroups SR.1.2), the algebra is abstractly isomorphic to its opposite, so "isomorphic to End or to End^op" does not determine a target; only the explicit map does. Say which: for instance, with Ind realised as functions on G/K and f acting by right convolution `φ ↦ φ⋆f`, whether the map f ↦ (φ ↦ φ⋆f) is multiplicative or anti-multiplicative for the stated `⋆`.

## C04 — Layer 1 cites CharacterTheory and InductionRestriction without sections, and CharacterTheory has no section on invariant Hermitian forms

The *Needs:* lines of §§1.1–1.3 say "CharacterTheory Maschke/Schur", "InductionRestriction induction and Frobenius reciprocity" and "CharacterTheory character orthogonality and invariant Hermitian forms over C". On main the first is CharacterTheory Layer 2, the second InductionRestriction Layer 2, orthogonality CharacterTheory Layer 3; name them. CharacterTheory's only treatment of invariant forms is the bilinear one of its Layer 7 (Frobenius–Schur); the positive-definite invariant Hermitian form used for the "unit K-fixed vector" of §1.3 is not there. Either state that averaging lemma as an item of §1.3 or drop "unit" in favour of the trace formula `ω_π(g) = tr(π(g) P_K)`, which needs no form.

## C05 — `IsGelfandPair` is vacuous when the characteristic of k divides |G|

The definition takes any field, and `convolution` multiplies by `(Fintype.card G : k)⁻¹`, which is 0 in that case; then every convolution is 0 and every subgroup is a "Gelfand pair" (S₃ with K trivial over a field of characteristic 3, although its group algebra is not commutative). No stated theorem becomes false (`gelfand_trick` is true and `gelfand_iff_fixed_dimension` assumes characteristic 0), but a consumer of the predicate gets the wrong notion. Either define it with the unnormalised sum, which gives the same predicate in good characteristic, or add `[Invertible (Fintype.card G : k)]` to the definition's docstring and signature.

## C06 — "checked against the textbooks and papers listed below" in the last section points at nothing

The section "Authorship and sources" is the last of the README; the references stand above it and contain two textbooks and no paper. Write "the textbooks listed under References".

## C07 — Part of the pull request's description is about other folders

The description says "The official topic checker accepts all four folders", reports "convention checks … for Hecke/DAHA q and t orientation, Y commutation and the symmetric-D factor", and distinguishes two Ram–Yip texts; this pull request adds one folder, which contains no Hecke or DAHA parameter and cites neither text. The text that would be right keeps the first two paragraphs, the dependency on MacdonaldPolynomials and the validation of this folder, and drops those sentences.

## N01 — Process text in the README

Pull-request numbers ("open #4565", "SymmetricGroupBlocks #3512": name PSHAlgebras and SymmetricGroupBlocks by roadmap and section), and the section "Supplier baseline and native statements" (commit hashes, "Elaboration is checked on OD only, with the exact receipt recorded in the PR description") will read as noise a year from now.

## N02 — Typography

Sub- and superscripts in TeX style outside code spans (`|K|^{-1}Σ_{k∈K}k`, `∏r^{m_r}m_r!`, `δ_{μν}2^{ℓ(μ)}z_μ`, `|H_n|^{-1}`), and missing spaces before numerals ("identity1", "length2r", "dimension1 for shapes2λ and0", "norms are24 and12").

## N03 — The Lean file's form

The module docstring is not in the "target signatures" form; `convolution`, `BiInvariant`, `IsGelfandPair` and `convolution_biinvariant` have no docstring; the README mentions none of the six Lean names, so a prose statement cannot be matched to its formal one.

## N04 — "the owned graph adapter" in the *Needs:* line of §2.1 is defined nowhere

Presumably the two-coloured union graph of two perfect matchings; say so where it is first used.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: identity of bi-invariant ⋆ | 1_K ⋆ g for left-K-invariant g; K = G | `(1_K⋆g)(x) = (|K|/|G|) g(x)`; K = G gives identity 1 | `(|G|/|K|)1_K` correct | none |
| Conventions: f ↦ f/|G| adapter | φ(f)∗φ(g) vs φ(f⋆g) | both `(f∗g)/|G|²` | algebra map | none |
| 1.1 corner algebra | G = C₂, K = 1; K = G | group algebra dim 2; dim 1 | consistent with examples | C03 |
| 1.2 three conditions (`gelfand_iff_fixed_dimension`) | trivial G; S₃ with K = 1; S₃ with K = C₂ | commutative, dims ≤ 1; noncommutative, dim 2 for the 2-dim irreducible; 2 double cosets, Ind = triv ⊕ std, dims 1,1,0 | iff holds both ways | R01, C05 |
| 1.2 Gelfand trick (`gelfand_trick`) | general: f(x⁻¹) = f(x), reindex z = yx | `(f⋆g)(x) = (f⋆g)(x⁻¹) = (g⋆f)(x)`; any field, vacuous if char divides order | true | R01 |
| `convolution_biinvariant` | reindex y = y′b | `f(axby⁻¹)g(y) → f(xy′⁻¹)g(y′)` | true; `simp`, `aesop` do not close it | none |
| 1.3 spherical basis | matrix coefficient c(g) = ⟨π(g)v,v⟩; C₂, K = 1 | Schur: `Σ_y c(xy⁻¹)c(y) = (|G|/d) c(x)`; sign⋆sign = sign | `ω⋆ω = ω/d`, `⟨ω,ω⟩ = 1/d`, (dim π)ω idempotent | C02, C04 |
| 2.1 double-coset sizes | n = 2, μ = (2), (1,1) | cosets 2 and 1, sum 3 = 24/8; `|HgH|` = 16 and 8, sum 24 | correct | C01, R02 |
| 2.2 `h_n[h_2] = Σ s_(2λ)` | n = 2 | `h_2[h_2] = s_4 + s_22`, dims 1 + 2 = 3 = index | correct; supplied by SymmetricFunctions §§4.5, 4.7 | none |
| 3.1 `Z_λ` | n = 1; n = 2 with ω_(1,1)(g_(2)) = −1/2 from orthogonality 1 + 2·(−1/2) = 0 | `p_1`; `p_1² + 2p_2`, `p_1² − p_2` | matches Examples | none |
| 3.2 norm | n = 2, `⟨p_1²,p_1²⟩_2 = 8`, `⟨p_2,p_2⟩_2 = 4` | 8 + 16 = 24 = 4!/1; 8 + 4 = 12 = 4!/2; general `Σ|HgH|ω² = (2n)!/dim` | correct | none |
| 3.2 `Z_λ = c_λ(2) P_λ^(2)` | λ = (2), (1,1) | c = 3·1, `3m_2 + 2m_11 = p_1² + 2p_2`; c = 2·1, `2m_11 = p_1² − p_2` | agrees with MacdonaldPolynomials §3.1 examples | none |
| 3.2 hook product | 2λ = (4), (2,2) | (3·4)(1·2) = 24 = 4·3·2·1; (2·3)(1·2) = 12 = 3·2·2·1 | correct | none |

- Downstream use: `Z_λ = J_λ^(2) = ∏(2a+l+1) P_λ^(2)` (README §3.2, the summary's goal), 6 clauses: Z_λ → §3.1; ω_λ → §§1.3, 2.2; g_μ and coset type → §2.1; p_μ and the stable ring → SchurWeyl §7.5, SymmetricFunctions §1.2; J, P, c_λ and the α-form at α = 2 → MacdonaldPolynomials §3.1 (open, new roadmap); hook formula → SchurWeyl Layer 5.
- Downstream use: commutative ⇔ dim V^K ≤ 1 (README §1.2), 4 clauses: convolution and bi-invariance → `Suggested.lean`; irreducible → Mathlib `Representation.IsIrreducible`; K-invariants → Mathlib `Representation.invariants`; char 0, algebraically closed → instance binders present in the elaborated type.
- Source locators checked against the text: 0 of 7 (see Not verifiable).
- Library declarations opened at the pin: 5 (`Representation.IsIrreducible`, `Representation.invariants`, `Equiv.Perm.nat_card_centralizer`, Tau Ceti `WreathProduct` hyperoctahedral lemmas, `TauCeti.frobeniusCharacteristic`); no Gelfand-pair or Jack declaration in either library.
- Cross-roadmap citations resolved: SR.1.2 with both labels, SchurWeyl Layers 4–6 and §§7.5–7.6, SymmetricFunctions §§4.3–4.5 and 4.7, MacdonaldPolynomials §3.1 at its open head (integral normalisation `c_λ(α) = ∏(α a + l + 1)` matches), PSHAlgebras and SymmetricGroupBlocks exist as open new roadmaps.
- Dependency check: `depcheck: 50 roadmaps, 196 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with three `sorry` warnings and nothing else; the six elaborated types were compared with the README (`BiInvariant` needs neither the field nor finiteness, which is harmless); one-tactic probes closed none of the three theorems.

Overlap check: read MacdonaldPolynomials, AffineHeckePolynomialRepresentations, DoubleAffineHeckeAlgebras, PSHAlgebras, SymmetricFunctions (scope and ownership), and by object SpecialFunctionsGroupModels; Jack functions: MacdonaldPolynomials; plethysm and cycle index: SymmetricFunctions; wreath-product characters: PSHAlgebras; Gel'fand pair and criterion: SpecialFunctionsGroupModels §5.1 on main (R01). Ownership was checked against the open pull requests whose files were available.

Source independence: 0 passages compared with 0 sources (Macdonald's text could not be read); largest share Macdonald 1995, 7 of 7 layer locators; contents not compared.

Research link: The target is Macdonald 1995, Ch. VII §2: the zonal polynomials of (S_2n, H_n) are the Jack functions at α = 2; it consumes the Jack construction of MacdonaldPolynomials §3.1 (Macdonald; Stanley 1989). Rests on the README and the MacdonaldPolynomials README.

## Not verifiable

- Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed.: VII.1 pp. 388–390 and (1.1)–(1.10); VII.2 (2.1)–(2.22), pp. 401–408; I.7 Example 4, I.8 Examples 5, 6(a); VI.10. No legal copy found (publisher's page refused access); all seven sampled targets rest on it, so their mathematics was computed and their locators were not checked. This includes the name `ch'`, the "averaging basis φ_μ" and the factor `|H_n|⁻¹` of §3.1.
- Serre, *Linear Representations of Finite Groups*: cited only for background consumed through other roadmaps; not opened.

## Source issues

- none

## For the human reviewers

- **Not tested.** Every locator is to Macdonald 1995, Ch. VII §§1–2, unreadable here. §§1.1–1.3 cite VII.1 (1.1)–(1.10) and §§2.1–3.2 cite VII.2 (2.1)–(2.22) in consecutive runs; whether the layers follow that chapter's arrangement or wording was not checked.
- **Scope.** The roadmap formalises two sections of one textbook chapter; README "References" lists no research article. The link to Jack functions runs through MacdonaldPolynomials, an open pull request by the same author.
